/*
 * File:   Main.c
 * Author: jayan
 *
 * Created on November 25, 2026, 2:25 PM
 */

// #define CLR_EXT_EEPROM

#include <xc.h>

#define _XTAL_FREQ 20000000U

#pragma config WDTE=OFF

#include "ADC_Interface.h"
#include "CLCD_Interface.h"
#include "I2C_Interface.h"
#include "Keypad_Scanner.h"
#include "rtc_interface.h"
#include "ext_eeprom_interface.h"

#define LINE1_DEFAULT_SCREEN_TITLE "TIME - EV - SP\0\0"
#define LINE1_LOG_SCREEN_TITLE "#   TIME  EV  SP"

#define EXT_EEPROM_USED_SPACE_ADDR 0x01U
#define EXT_EEPROM_BB_DATA_ADDR 0x03U
#define EXT_EEPROM_MAGIC_STRING_ADDR 0x00U
#define EXT_EEPROM_MAGIC_STRING 0xBCU

#define BB_EVENT_ITER2 9
#define BB_SPEED_ITER2 12

#define BB_SP_MAX 99U

#define BB_GR_NEUTRAL 'N'
#define BB_GR_1 '1'
#define BB_GR_2 '2'
#define BB_GR_3 '3'
#define BB_GR_4 '4'
#define BB_GR_5 '5'
#define BB_GR_6 '6'
#define BB_GR_REVERSE 'R'
#define BB_GR_PARK 'P'
#define BB_GR_DEFAULT "ON"
#define BB_GR_COLLISION 'C'

typedef enum _sm_blackbox {
    BB_NC = 0,
    DEFAULT_SCREEN,
    LOGIN_SCREEN,
    LOG_SCREEN,
    CLEAN_LOG
} sm_blackbox_e;

typedef struct _bb_quantum {
    rtc_time_t time;
    int8_t gear;
    uint8_t speed;
}bb_quantum_t;

static void timeToString(rtc_time_t *time, char *str_begloc);
static inline void displayEventCLCD(void);
static void displaySpeedCLCD(void);
static inline sm_blackbox_e updateBB(uint16_t opt);
static void clr_ext_eeprom(void);

static char line1[CLCD_LINE_LEN + 1U] = LINE1_DEFAULT_SCREEN_TITLE;
static char line2[CLCD_LINE_LEN + 1U] = {0};

static int8_t bb_gear;
static uint8_t bb_speed;
static uint8_t change_flag;

static uint16_t ext_eeprom_used_space = 0U;

void main(void) {
    bb_gear = -1;
    bb_speed = 0U;
    change_flag = 0U;

    uint8_t bb_quant_len = (uint8_t)sizeof(bb_quantum_t);
    sm_blackbox_e state = DEFAULT_SCREEN;
    
    while(rtc_init(_XTAL_FREQ, __TIME__) != I2C_SUCCESS);
    CLCD_init(CLCD_OPTION_OFF, CLCD_OPTION_ON, CLCD_OPTION_ON, CLCD_OPTION_OFF, CLCD_OPTION_OFF);
    keypad_keys_init(KEY0 | KEY1 | KEY2 | KEY3);
    adc_init();
    ext_eeprom_init(_XTAL_FREQ);
    
    if(ext_eeprom_read(EXT_EEPROM_MAGIC_STRING_ADDR) != EXT_EEPROM_MAGIC_STRING) {
        ext_eeprom_write(EXT_EEPROM_MAGIC_STRING_ADDR, EXT_EEPROM_MAGIC_STRING);
        ext_eeprom_write_bytes(EXT_EEPROM_USED_SPACE_ADDR, (uint8_t)sizeof(uint16_t), &ext_eeprom_used_space);
    }
    else {
        ext_eeprom_read_bytes(EXT_EEPROM_USED_SPACE_ADDR, (uint8_t)sizeof(uint16_t), (void*)&ext_eeprom_used_space);
    }

#ifdef CLR_EXT_EEPROM
    clr_ext_eeprom();
#endif
    
    writeStringCLCD((const unsigned char*)line1, CLCD_GET_ADDR(0,0));
    
    while(1) {
        switch(state) {
            case DEFAULT_SCREEN: {
                rtc_time_t curr_ts = {0};
                curr_ts = rtc_gettime();
                timeToString(&curr_ts, line2);
                
                sm_blackbox_e ret = updateBB(scanKeys_keypad_block(KEYPAD_EDGE_TRIGGER, DEBOUNCE_BLOCK_DELAY_MS));
                if(ret != BB_NC) {
                    state = ret;
                }
                
                displayEventCLCD();
                displaySpeedCLCD();
                
                writeStringCLCD((const unsigned char*)line2, CLCD_GET_ADDR(1,0));
                
                if(change_flag == 1U) {
                    bb_quantum_t curr_quant = {0};
                    change_flag = 0U;
                    
                    curr_quant.gear = bb_gear;
                    curr_quant.speed = bb_speed;
                    curr_quant.time = curr_ts;
                    
                    ext_eeprom_write_bytes((EXT_EEPROM_BB_DATA_ADDR + (uint8_t)(ext_eeprom_used_space*bb_quant_len)), bb_quant_len, (const void*)&curr_quant);
                    ext_eeprom_used_space++;
                    ext_eeprom_write_bytes(EXT_EEPROM_USED_SPACE_ADDR, (uint8_t)sizeof(uint16_t), &ext_eeprom_used_space);
                }
                
                break;
            }
            case LOGIN_SCREEN: {
                break;
            }
            case LOG_SCREEN: {
                break;
            }
            case CLEAN_LOG: {
                break;
            }
            case BB_NC: {
                break;
            }
        }
        __delay_ms(100);
    }
    
    return;
}

static void clr_ext_eeprom(void) {
    uint8_t half_size = 0xFFU;
    ext_eeprom_clear_bytes(0x00U, half_size);
    ext_eeprom_clear_bytes(half_size, half_size);
    while(1);
}

static void displaySpeedCLCD(void) {
    int iter2 = BB_SPEED_ITER2;
    uint16_t pot = adc_read(ADC_CHANNEL0);
    pot = (pot*BB_SP_MAX)/ADC_MAX;
    
    line2[iter2++] = (char)(pot/10U) + '0';
    line2[iter2] = (char)(pot%10U) + '0';
    
    if(bb_speed != (uint8_t)pot) {
        bb_speed = (uint8_t)pot;
        change_flag = 1U;
    }
    
    return;
}

static inline sm_blackbox_e updateBB(uint16_t opt) {
    sm_blackbox_e val = BB_NC;
    if((opt & KEY0) != 0U) {
        change_flag = 1U;
        bb_gear++;
        if(bb_gear > 8) {
            bb_gear = 0;
        }
    }
    if((opt & KEY1) != 0U) {
        change_flag = 1U;
        if(bb_gear != -2) {
            bb_gear--;
            if(bb_gear < 0) {
                bb_gear = 8;
            }
        }
        else {
            bb_gear = -1;
        }
    }
    if((opt & KEY2) != 0U) {
        change_flag = 1U;
        bb_gear = -2;
    }
    if((opt & KEY3) != 0U) {
        change_flag = 1U;
        val = LOGIN_SCREEN;
    }
    
    return val;    
}

static inline void displayEventCLCD(void) {
    int iter2 = BB_EVENT_ITER2;
    switch(bb_gear) {
        case -2: {
            line2[iter2++] = BB_GR_COLLISION;
            break;
        }
        case 0: {
            line2[iter2++] = BB_GR_NEUTRAL;
            break;
        }
        case 1: {
            line2[iter2++] = BB_GR_1;
            break;
        }
        case 2: {
            line2[iter2++] = BB_GR_2;
            break;
        }
        case 3: {
            line2[iter2++] = BB_GR_3;
            break;
        }
        case 4: {
            line2[iter2++] = BB_GR_4;
            break;
        }
        case 5: {
            line2[iter2++] = BB_GR_5;
            break;
        }
        case 6: {
            line2[iter2++] = BB_GR_6;
            break;
        }
        case 7: {
            line2[iter2++] = BB_GR_REVERSE;
            break;
        }
        case 8: {
            line2[iter2++] = BB_GR_PARK;
            break;
        }
        default: {
            const char *tmp = BB_GR_DEFAULT;
            line2[iter2++] = tmp[0];
            line2[iter2++] = tmp[1];
        }
    }
    line2[iter2] = ' ';
        
    return;
}

static void timeToString(rtc_time_t *time, char *str_begloc) {
    int iter2 = 0;
    str_begloc[iter2++] = (time->hours / 10U) + '0';
    str_begloc[iter2++] = (time->hours % 10U) + '0';
    str_begloc[iter2++] = ':';
    str_begloc[iter2++] = (time->minutes / 10U) + '0';
    str_begloc[iter2++] = (time->minutes % 10U) + '0';
    str_begloc[iter2++] = ':';
    str_begloc[iter2++] = (time->seconds / 10U) + '0';
    str_begloc[iter2++] = (time->seconds % 10U) + '0';
    str_begloc[iter2++] = ' ';

    return;
}


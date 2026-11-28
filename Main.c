/*
 * File:   Main.c
 * Author: jayan
 *
 * Created on November 25, 2026, 2:25 PM
 */

#include <xc.h>

#pragma config WDTE=OFF
#define _XTAL_FREQ 20000000U

#include "ADC_Interface.h"
#include "CLCD_Interface.h"
#include "I2C_Interface.h"
#include "Keypad_Scanner.h"
#include "non-block-delay-T0.h"
#include "non-block-delay-T2.h"
#include "rtc_interface.h"

#define LINE1_DEFAULT_SCREEN_TITLE "TIME - EV - SP\0\0"
#define LINE1_LOG_SCREEN_TITLE "#   TIME  EV  SP"

#define BB_EVENT_ITER2 9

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

static void timeToString(rtc_time_t *time, char *str_begloc);
static inline void displayTimestampCLCD(void);
static inline void displayEventCLCD(void);
static void displaySpeedCLCD(void);
static inline sm_blackbox_e updateBB(uint16_t opt);

static char line1[CLCD_LINE_LEN + 1U] = LINE1_DEFAULT_SCREEN_TITLE;
static char line2[CLCD_LINE_LEN + 1U] = {0};

static int8_t bb_gear = -1;
static uint8_t bb_speed = 0U;

void __interrupt() globalISR(void) {
    
}

void main(void) {
    sm_blackbox_e state = DEFAULT_SCREEN;
    
    while(rtc_init(_XTAL_FREQ, __TIME__) != I2C_SUCCESS);
    CLCD_init(CLCD_OPTION_OFF, CLCD_OPTION_ON, CLCD_OPTION_ON, CLCD_OPTION_OFF, CLCD_OPTION_OFF);
    keypad_keys_init(KEY0 | KEY1 | KEY2 | KEY3);
    
    writeStringCLCD((const unsigned char*)line1, CLCD_GET_ADDR(0,0));
    
    while(1) {
        switch(state) {
            case DEFAULT_SCREEN: {
                displayTimestampCLCD();
                sm_blackbox_e ret = updateBB(scanKeys_keypad_block(KEYPAD_EDGE_TRIGGER, DEBOUNCE_BLOCK_DELAY_MS));
                if(ret != BB_NC) {
                    state = ret;
                }
                displayEventCLCD();
                writeStringCLCD((const unsigned char*)line2, CLCD_GET_ADDR(1,0));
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
        __delay_ms(10);
    }
    
    return;
}

static inline sm_blackbox_e updateBB(uint16_t opt) {
    sm_blackbox_e val = BB_NC;
    if((opt & KEY0) != 0U) {
        bb_gear++;
        if(bb_gear > 8) {
            bb_gear = 0;
        }
    }
    if((opt & KEY1) != 0U) {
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
        bb_gear = -2;
    }
    if((opt & KEY3) != 0U) {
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

static inline void displayTimestampCLCD(void) {
    rtc_time_t curr;
    curr = rtc_gettime();
    timeToString(&curr, line2);
    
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


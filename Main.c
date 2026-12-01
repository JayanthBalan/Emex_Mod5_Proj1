/*
 * File:   Main.c
 * Author: jayan
 *
 * Created on November 25, 2026, 2:25 PM
 */

// #define SCRUB_EXT_EEPROM

#include <xc.h>

#define _XTAL_FREQ 20000000U

#pragma config WDTE=OFF

#include "ADC_Interface.h"
#include "CLCD_Interface.h"
#include "I2C_Interface.h"
#include "Keypad_Scanner.h"
#include "rtc_interface.h"
#include "ext_eeprom_interface.h"
#include "UART_Interface.h"

#define LINE1_DEFAULT_SCREEN_TITLE "  TIME - EV - SP" "\0"
#define LINE1_LOG_SCREEN_TITLE "# TIME   EV  SP" "\0"
#define LINE1_LOGIN_SCREEN_TITLE "PASSWORD" "\0"
#define LINE1_SET_TIME_SCREEN_TITLE "    HH:MM:SS    " "\0"

#define EMPTY_LINE "                "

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

#define PASSWORD_CNT 4U
#define LOGIN_TRIES 4U
#define PASSWORD_VALUE 0x0A

#define MENU_VIEW_LOG_OPT "    VIEW LOG" "\0"
#define MENU_SET_TIME_OPT "    SET TIME" "\0"
#define MENU_CLEAN_LOG_OPT "    CLEAN LOG" "\0"
#define MENU_DOWNLOAD_LOG_OPT "    DOWNLOAD LOG" "\0"

#define LINE2_SET_TIME_SCREEN "    X0:00:00    " "\0"
#define LINE2_SET_TIME_SCREEN_IDX1 4
#define LINE2_SET_TIME_SCREEN_IDX2 11

#define LOG_VIEW_CLCD_OFFSET 2

typedef enum _sm_blackbox {
    BB_NC = 0,
    DEFAULT_SCREEN,
    LOGIN_SCREEN,
    LOG_SCREEN,
    SET_TIME_SCREEN,
    MENU_SCREEN,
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
static void scrub_ext_eeprom(void);
static inline void str_equate(char *dest, char *src);
static void fillLogLineCLCD(int idx, uint8_t line_num, bb_quantum_t quant);
static inline void clearLinesCLCD(void);
static inline void stringToTime(char *str, char *time);
static void serialTransferLogs(void);

static char line1[CLCD_LINE_LEN + 1U] = LINE1_DEFAULT_SCREEN_TITLE;
static char line2[CLCD_LINE_LEN + 1U] = {0};

static int8_t bb_gear;
static uint8_t bb_speed;
static uint8_t change_flag;

static uint16_t ext_eeprom_used_space = 0U;
static uint8_t ext_eeprom_circled = 0U;

static void __interrupt() globalISR(void) {
    if(PIE1bits.RCIE && PIR1bits.RCIF) {
        uart_isr();
    }
}

void main(void) {
    bb_gear = -1;
    bb_speed = 0U;
    change_flag = 0U;

    uint8_t bb_quant_len = (uint8_t)sizeof(bb_quantum_t);
    sm_blackbox_e state = DEFAULT_SCREEN;
    
    uint8_t login_try = 0U;
    uint8_t pass_iter = 0U;
    uint8_t password = 0U;
    
    uint8_t ext_eeprom_log_flag;
    uint8_t ext_eeprom_log_flag2;
    uint8_t setTimeScreenFlag;
    int time_mod_iter2;
    
    while(rtc_init(_XTAL_FREQ, __TIME__) != I2C_SUCCESS);
    CLCD_init(CLCD_OPTION_OFF, CLCD_OPTION_ON, CLCD_OPTION_ON, CLCD_OPTION_OFF, CLCD_OPTION_OFF);
    keypad_keys_init(KEY0 | KEY1 | KEY2 | KEY3 | KEY4 | KEY5);
    adc_init();
    ext_eeprom_init(_XTAL_FREQ);
    uart_init(9600U, _XTAL_FREQ);
    writeBytes_uart((const uint8_t*)"Serial Link Established", 24U);
    putByte_uart((uint8_t)'\n');
    __delay_ms(500U);
    
    if(ext_eeprom_read(EXT_EEPROM_MAGIC_STRING_ADDR) != EXT_EEPROM_MAGIC_STRING) {
        ext_eeprom_write(EXT_EEPROM_MAGIC_STRING_ADDR, EXT_EEPROM_MAGIC_STRING);
        ext_eeprom_write_bytes(EXT_EEPROM_USED_SPACE_ADDR, (uint8_t)sizeof(uint16_t), &ext_eeprom_used_space);
    }
    else {
        ext_eeprom_read_bytes(EXT_EEPROM_USED_SPACE_ADDR, (uint8_t)sizeof(uint16_t), (void*)&ext_eeprom_used_space);
    }

#ifdef SCRUB_EXT_EEPROM
    scrub_ext_eeprom();
#endif
    
    while(1) {
        switch(state) {
            case DEFAULT_SCREEN: {
                rtc_time_t curr_ts = {0};
                curr_ts = rtc_gettime();
                timeToString(&curr_ts, line2);
                
                sm_blackbox_e ret = updateBB(scanKeys_keypad_block(KEYPAD_EDGE_TRIGGER, DEBOUNCE_BLOCK_DELAY_MS));
                if(ret != BB_NC) {
                    state = ret;
                    clearLinesCLCD();
                }
                
                displayEventCLCD();
                displaySpeedCLCD();
                
                if(change_flag == 1U) {
                    change_flag = 0U;
                    bb_quantum_t curr_quant = {0};
                    
                    curr_quant.gear = bb_gear;
                    curr_quant.speed = bb_speed;
                    curr_quant.time = curr_ts;
                    
                    if((EXT_EEPROM_BB_DATA_ADDR + (uint8_t)(ext_eeprom_used_space*bb_quant_len) + bb_quant_len) > 0xFFU) {
                        ext_eeprom_used_space = 0U;
                        ext_eeprom_circled = 1U;
                    }
                    
                    ext_eeprom_write_bytes((EXT_EEPROM_BB_DATA_ADDR + (uint8_t)(ext_eeprom_used_space*bb_quant_len)), bb_quant_len, (const void*)&curr_quant);
                    ext_eeprom_used_space++;
                    ext_eeprom_write_bytes(EXT_EEPROM_USED_SPACE_ADDR, (uint8_t)sizeof(uint16_t), &ext_eeprom_used_space);
                }
                
                break;
            }
            case LOGIN_SCREEN: {
                if((password & 0x0F) == (PASSWORD_VALUE & 0x0F)) {
                    __delay_ms(500U);
                    state = MENU_SCREEN;
                    clearLinesCLCD();
                    break;
                }
                if(login_try >= LOGIN_TRIES) {
                    __delay_ms(500U);
                    state = DEFAULT_SCREEN;
                    password = 0U;
                    clearLinesCLCD();
                    str_equate(line1, LINE1_DEFAULT_SCREEN_TITLE);
                    break;
                }
                if(pass_iter >= PASSWORD_CNT) {
                    __delay_ms(1000U);
                    pass_iter = 0U;
                    login_try++;
                    password = 0U;
                    line2[0] = 0;
                    line1[0] = 0;
                    writeStringCLCD((const unsigned char*)EMPTY_LINE, CLCD_GET_ADDR(1,0));
                    break;
                }
                
                str_equate(line1, LINE1_LOGIN_SCREEN_TITLE);
                
                uint16_t keys = scanKeys_keypad_block(KEYPAD_EDGE_TRIGGER, DEBOUNCE_BLOCK_DELAY_MS);
                if((keys & KEY0) != 0U) {
                    line2[pass_iter] = '*';
                    password |= (1U << pass_iter);
                    line2[++pass_iter] = 0;
                }
                if((keys & KEY1) != 0U) {
                    line2[pass_iter] = '*';
                    password &= ~(1U << pass_iter);
                    line2[++pass_iter] = 0;
                }
                if((keys & KEY2) != 0U) {
                    __delay_ms(500U);
                    state = DEFAULT_SCREEN;
                    password = 0U;
                    clearLinesCLCD();
                    str_equate(line1, LINE1_DEFAULT_SCREEN_TITLE);
                }
                
                break;
            }
            case MENU_SCREEN: {
                static uint8_t menu_iter = 0U;
                static uint8_t menu_sel_iter = 0U;
                static char *menu_opts[4] = {MENU_VIEW_LOG_OPT, MENU_SET_TIME_OPT, MENU_CLEAN_LOG_OPT, MENU_DOWNLOAD_LOG_OPT};
                
                uint16_t keys = scanKeys_keypad_block(KEYPAD_EDGE_TRIGGER, DEBOUNCE_BLOCK_DELAY_MS);
                if((keys & KEY0) != 0U) {
                    menu_sel_iter++;
                    clearCLCD();
                }
                if((keys & KEY1) != 0U) {
                    if(((menu_sel_iter == 0U) && (menu_iter%4U == 2U)) || ((menu_sel_iter == 1U) && (menu_iter%4U == 1U))) {
                        state = CLEAN_LOG;
                    }
                    else if(((menu_sel_iter == 0U) && (menu_iter%4U == 1U)) || ((menu_sel_iter == 1U) && (menu_iter%4U == 0U))) {
                        state = SET_TIME_SCREEN;
                        setTimeScreenFlag = 0U;
                    }
                    else if(((menu_sel_iter == 0U) && (menu_iter%4U == 0U)) || ((menu_sel_iter == 1U) && (menu_iter%4U == 3U))) {
                        state = LOG_SCREEN;
                        ext_eeprom_log_flag = 0U;
                        ext_eeprom_log_flag2 = 0U;
                    }
                    else {
                        serialTransferLogs();
                    }
                    clearLinesCLCD();
                    break;
                }
                if((keys & KEY2) != 0U) {
                    state = DEFAULT_SCREEN;
                    clearLinesCLCD();
                    str_equate(line1, LINE1_DEFAULT_SCREEN_TITLE);
                    str_equate(line2, EMPTY_LINE);
                    break;
                }
                
                if(menu_sel_iter > 1U) {
                    menu_iter++;
                    menu_sel_iter = 0U;
                    clearCLCD();
                }
                
                str_equate(line1, menu_opts[(menu_iter%4U)]);
                str_equate(line2, menu_opts[((menu_iter + 1U)%4U)]);
                
                if(menu_sel_iter%2U == 0U) {
                    line1[0] = '-';
                    line1[1] = '>';
                }
                else {
                    line2[0] = '-';
                    line2[1] = '>';
                }
                        
                break;
            }
            case SET_TIME_SCREEN: {
                if(setTimeScreenFlag == 0U) {
                    str_equate(line1, LINE1_SET_TIME_SCREEN_TITLE);
                    str_equate(line2, LINE2_SET_TIME_SCREEN);
                    time_mod_iter2 = LINE2_SET_TIME_SCREEN_IDX1;
                    setTimeScreenFlag = 1U;
                }
                
                uint16_t keys = scanKeys_keypad_block(KEYPAD_EDGE_TRIGGER, DEBOUNCE_BLOCK_DELAY_MS);
                if((keys & KEY0) != 0U) {
                    line2[time_mod_iter2]++;
                    if(line2[time_mod_iter2] > '9' || line2[time_mod_iter2] < '0') {
                        line2[time_mod_iter2] = '0';
                    }
                }
                if((keys & KEY1) != 0U) {
                    time_mod_iter2++;
                    if(time_mod_iter2 > LINE2_SET_TIME_SCREEN_IDX2) {
                        time_mod_iter2 = LINE2_SET_TIME_SCREEN_IDX1;
                    }
                    if(line2[time_mod_iter2] == ':') {
                        time_mod_iter2++;
                    }
                    line2[time_mod_iter2] = 'X';
                }
                if((keys & KEY2) != 0U) {
                    state = DEFAULT_SCREEN;
                    char time_mod[9];
                    stringToTime(line2, time_mod);
                    while(rtc_reinit(_XTAL_FREQ, time_mod) != I2C_SUCCESS);
                    clearLinesCLCD();
                    str_equate(line1, LINE1_DEFAULT_SCREEN_TITLE);
                }
                if((keys & KEY5) != 0U) {
                    state = MENU_SCREEN;
                    clearLinesCLCD();
                }
                if((keys & KEY4) != 0U) {                    
                    time_mod_iter2--;
                    if(time_mod_iter2 < LINE2_SET_TIME_SCREEN_IDX1) {
                        time_mod_iter2 = LINE2_SET_TIME_SCREEN_IDX2;
                    }
                    if(line2[time_mod_iter2] == ':') {
                        time_mod_iter2--;
                    }
                    line2[time_mod_iter2] = 'X';
                }
                if((keys & KEY3) != 0U) {
                    line2[time_mod_iter2]--;
                    if(line2[time_mod_iter2] < '0' || line2[time_mod_iter2] > '9') {
                        line2[time_mod_iter2] = '9';
                    }
                }
                
                break;
            }
            case LOG_SCREEN: {
                static uint8_t ext_eeprom_log_iter = 0U;
                if(ext_eeprom_log_flag2 == 0U) {
                    str_equate(line1, LINE1_LOG_SCREEN_TITLE);
                    ext_eeprom_log_iter = 0U;
                    ext_eeprom_log_flag2 = 1U;
                }
                if(ext_eeprom_circled == 1U && ext_eeprom_log_flag == 0U) {
                    ext_eeprom_log_iter = (uint8_t)(ext_eeprom_used_space + 1U);
                    ext_eeprom_log_flag = 1U;
                }
                
                uint16_t keys = scanKeys_keypad_block(KEYPAD_EDGE_TRIGGER, DEBOUNCE_BLOCK_DELAY_MS);
                if((keys & KEY0) != 0U) {
                    ext_eeprom_log_iter++;
                    clearCLCD();
                }
                if((keys & KEY1) != 0U) {
                    if(ext_eeprom_log_iter == 0U && ext_eeprom_circled == 0U) {
                        ext_eeprom_log_iter = (uint8_t)(ext_eeprom_used_space - 1U);
                    }
                    else {
                        ext_eeprom_log_iter--;
                    }
                    clearCLCD();
                }
                if((keys & KEY2) != 0U) {
                    clearLinesCLCD();
                    state = MENU_SCREEN;
                    break;
                }
                
                if((ext_eeprom_circled == 0U && ext_eeprom_log_iter >= ext_eeprom_used_space) || (ext_eeprom_circled == 1U)) {
                    ext_eeprom_log_iter = 0U;
                }
                if((keys & (KEY0 | KEY1)) != 0U) {
                    bb_quantum_t quantum1, quantum2;
                    ext_eeprom_read_bytes((EXT_EEPROM_BB_DATA_ADDR + (uint8_t)(ext_eeprom_log_iter*bb_quant_len)), bb_quant_len, &quantum1);
                    ext_eeprom_read_bytes((EXT_EEPROM_BB_DATA_ADDR + (uint8_t)((ext_eeprom_log_iter + 1U)*bb_quant_len)), bb_quant_len, &quantum2);

                    fillLogLineCLCD((int)ext_eeprom_log_iter, 0, quantum1);
                    if((ext_eeprom_log_iter + 1U) < ext_eeprom_used_space) {
                        fillLogLineCLCD((int)(ext_eeprom_log_iter + 1U), 1, quantum2);
                    }
                    else {
                        line2[0] = '\0';
                    }
                }
                
                break;
            }
            case CLEAN_LOG: {
                writeStringCLCD((const unsigned char*)"Scrubbing", CLCD_GET_ADDR(1,0));
                scrub_ext_eeprom();
                writeStringCLCD((const unsigned char*)"BlackBox Reset", CLCD_GET_ADDR(1,0));
                __delay_ms(1000);
                writeStringCLCD((const unsigned char*)EMPTY_LINE, CLCD_GET_ADDR(1,0));
                
                line2[0] = 0;
                state = DEFAULT_SCREEN;
                ext_eeprom_used_space = 0U;
                
                str_equate(line1, LINE1_DEFAULT_SCREEN_TITLE);
                ext_eeprom_write(EXT_EEPROM_MAGIC_STRING_ADDR, EXT_EEPROM_MAGIC_STRING);
                ext_eeprom_write_bytes(EXT_EEPROM_USED_SPACE_ADDR, (uint8_t)sizeof(uint16_t), &ext_eeprom_used_space);
                break;
            }
            case BB_NC: {
                break;
            }
        }
        __delay_ms(50);
        writeStringCLCD((const unsigned char*)line1, CLCD_GET_ADDR(0,0));
        writeStringCLCD((const unsigned char*)line2, CLCD_GET_ADDR(1,0));
    }
    
    return;
}

static void serialTransferLogs(void) {
    bb_quantum_t quantum1;
    uint8_t unit_len = (uint8_t)sizeof(bb_quantum_t);
    uint8_t beg;
    uint8_t end;
    
    if(ext_eeprom_circled == 0U) {
        beg = 0U;
        end = (uint8_t)ext_eeprom_used_space;
    }
    else {
        beg = (uint8_t)ext_eeprom_used_space + 1U;
        end = (uint8_t)ext_eeprom_used_space;
    }
    
    for(uint8_t idx = beg; idx != end; idx++) {
        ext_eeprom_read_bytes((EXT_EEPROM_BB_DATA_ADDR + (uint8_t)(idx*unit_len)), unit_len, &quantum1);
        fillLogLineCLCD((int)idx, 0, quantum1);
        writeBytes_uart((const uint8_t*)line1, (CLCD_LINE_LEN + 1U));
        putByte_uart((uint8_t)'\n');
    }
    
    return;
}

static inline void clearLinesCLCD(void) {
    clearCLCD();
    line1[0] = 0;
    line2[0] = 0;
    
    return;
}

static void fillLogLineCLCD(int idx, uint8_t line_num, bb_quantum_t quant) {
    char *line = (line_num == 1U) ? line2 : line1;
    int iter = BB_SPEED_ITER2 + LOG_VIEW_CLCD_OFFSET;
    
    for(int x = 0; x < (CLCD_LINE_LEN + 1U); x++) {
        line[x] = ' ';
    }
    line[CLCD_LINE_LEN] = 0;
    
    line[iter++] = (char)(quant.speed/10U) + '0';
    line[iter++] = (char)(quant.speed%10U) + '0';
    
    iter = BB_EVENT_ITER2 + LOG_VIEW_CLCD_OFFSET;
    switch(quant.gear) {
        case -2: {
            line[iter++] = BB_GR_COLLISION;
            break;
        }
        case 0: {
            line[iter++] = BB_GR_NEUTRAL;
            break;
        }
        case 1: {
            line[iter++] = BB_GR_1;
            break;
        }
        case 2: {
            line[iter++] = BB_GR_2;
            break;
        }
        case 3: {
            line[iter++] = BB_GR_3;
            break;
        }
        case 4: {
            line[iter++] = BB_GR_4;
            break;
        }
        case 5: {
            line[iter++] = BB_GR_5;
            break;
        }
        case 6: {
            line[iter++] = BB_GR_6;
            break;
        }
        case 7: {
            line[iter++] = BB_GR_REVERSE;
            break;
        }
        case 8: {
            line[iter++] = BB_GR_PARK;
            break;
        }
        default: {
            const char *tmp = BB_GR_DEFAULT;
            line[iter++] = tmp[0];
            line[iter++] = tmp[1];
        }
    }
    line[iter] = ' ';
    
    iter = LOG_VIEW_CLCD_OFFSET;
    line[iter++] = (quant.time.hours / 10U) + '0';
    line[iter++] = (quant.time.hours % 10U) + '0';
    line[iter++] = ':';
    line[iter++] = (quant.time.minutes / 10U) + '0';
    line[iter++] = (quant.time.minutes % 10U) + '0';
    line[iter++] = ':';
    line[iter++] = (quant.time.seconds / 10U) + '0';
    line[iter++] = (quant.time.seconds % 10U) + '0';
    line[iter] = ' ';
    
    line[0] = (char)(idx%10) + '0';
    line[1] = ' ';
    
    return;
}

static inline void stringToTime(char *str, char* time) {
    for(int idx = LINE2_SET_TIME_SCREEN_IDX1; idx <= LINE2_SET_TIME_SCREEN_IDX2; idx++) {
        if(str[idx] == 'X') {
            time[idx - LINE2_SET_TIME_SCREEN_IDX1] = '0';
        }
        else {
            time[idx - LINE2_SET_TIME_SCREEN_IDX1] = str[idx];
        }
    }
    time[LINE2_SET_TIME_SCREEN_IDX2 - LINE2_SET_TIME_SCREEN_IDX1 + 1] = 0;
    
    return;
}

static inline void str_equate(char *dest, char *src) {
    int x = 0;
    while(src[x] != 0) {
        dest[x] = src[x];
        x++;
    }
    dest[x] = 0;
    
    return;
}

static void scrub_ext_eeprom(void) {
    uint8_t half_size = 0xFFU;
    ext_eeprom_clear_bytes(0x00U, half_size);
    ext_eeprom_clear_bytes(half_size, half_size);
    writeStringCLCD((const unsigned char*)"CLEAR COMPLETE", CLCD_GET_ADDR(1,0));
#ifdef SCRUB_EXT_EEPROM
    while(1);
#endif
}

static void displaySpeedCLCD(void) {
    int iter2 = BB_SPEED_ITER2;
    uint16_t pot = adc_read(ADC_CHANNEL0);
    pot = (pot*BB_SP_MAX)/ADC_MAX;
    
    line2[iter2++] = ' ';
    line2[iter2++] = ' ';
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
    str_begloc[iter2] = ' ';

    return;
}


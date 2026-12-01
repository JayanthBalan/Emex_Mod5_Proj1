
#include "UART_Interface.h"
#include <stdlib.h>

#define MAX_BUFFER_SIZE 32U

static volatile uint8_t uart_buffer[MAX_BUFFER_SIZE];
static volatile uint8_t rd_off = 0U;
static volatile uint8_t wr_off = 0U;
static volatile uint8_t buffer_ov = 0U;

void uart_init(uint32_t bauds, uint32_t Fosc) {
    TRISCbits.TRISC6 = 0U;
    TRISCbits.TRISC7 = 1U;

    TXSTAbits.SYNC = 0U;
    TXSTAbits.BRGH = 1U;
    TXSTAbits.TXEN = 1U;

    SPBRG = (uint8_t)((Fosc / (16UL * bauds)) - 1UL);

    RCSTAbits.SPEN = 1U;
    RCSTAbits.CREN = 1U;

    rd_off = 0U;
    wr_off = 0U;
    buffer_ov = 0U;

    PIE1bits.RCIE = 1U;
    
    INTCONbits.PEIE = 1U;
    INTCONbits.GIE = 1U;

    return;
}

void uart_isr(void) {

    if(RCSTAbits.OERR == 1U) {
        RCSTAbits.CREN = 0U;
        RCSTAbits.CREN = 1U;
    }

    while(PIR1bits.RCIF == 1U) {

        uint8_t framing_error = RCSTAbits.FERR;
        uint8_t byte = RCREG;

        if(framing_error == 0U) {

            uint8_t next_wr = (uint8_t)((wr_off + 1U) & (MAX_BUFFER_SIZE - 1U));

            if(next_wr != rd_off) {
                uart_buffer[wr_off] = byte;
                wr_off = next_wr;
            }
            else {
                buffer_ov = 1U;
            }
        }
    }

    return;
}

uint8_t getByte_uart(uint8_t *data) {
    if(rd_off == wr_off) {
        return 1U;
    }

    *data = uart_buffer[rd_off];
    rd_off = (uint8_t)((rd_off + 1U) & (MAX_BUFFER_SIZE - 1U));

    return 0U;
}

void putByte_uart(uint8_t data) {
    while(PIR1bits.TXIF != 1U) {
        continue;
    }

    TXREG = data;

    return;
}

void writeBytes_uart(const uint8_t *data, uint8_t size) {

    for(uint8_t iter = 0U; iter < size; iter++) {
        putByte_uart(data[iter]);
    }

    return;
}

uint8_t readBytes_uart(uint8_t *data, uint8_t size) {

    uint8_t iter;

    for(iter = 0U; iter < size; iter++) {

        if(getByte_uart(&data[iter]) == 1U) {
            break;
        }
    }

    return iter;
}

void uart_deinit(void) {
    PIE1bits.RCIE = 0U;

    TXSTAbits.TXEN = 0U;
    RCSTAbits.CREN = 0U;
    RCSTAbits.SPEN = 0U;

    rd_off = 0U;
    wr_off = 0U;
    buffer_ov = 0U;

    return;
}

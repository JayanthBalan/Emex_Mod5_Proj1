/* 
 * File:   UART_Interface.h
 * Author: jayan
 *
 * Created on November 3, 2026, 11:39 AM
 */

#ifndef UART_INTERFACE_H
#define	UART_INTERFACE_H

#include "xc.h"
#include "stdint.h"

#ifdef	__cplusplus
extern "C" {
#endif
    
    void uart_init(uint32_t bauds, uint32_t Fosc);

    uint8_t getByte_uart(uint8_t *data);
    void putByte_uart(uint8_t data);

    void uart_isr(void);

    void writeBytes_uart(const uint8_t *data, uint8_t size);
    uint8_t readBytes_uart(uint8_t *data, uint8_t size);

    void uart_deinit(void);

#ifdef	__cplusplus
}
#endif

#endif	/* UART_INTERFACE_H */


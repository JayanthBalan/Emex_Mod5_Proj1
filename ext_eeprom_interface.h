/* 
 * File:   ext_eeprom_interface.h
 * Author: jayan
 *
 * Created on November 27, 2026, 12:09 PM
 */

#ifndef EXT_EEPROM_INTERFACE_H
#define	EXT_EEPROM_INTERFACE_H

#include <stdint.h>

#ifndef _XTAL_FREQ
    #define _XTAL_FREQ 20000000U
#endif

#define EXT_EEPROM_ADDRESS 0x50U

#ifdef	__cplusplus
extern "C" {
#endif
    
    void ext_eeprom_init(uint32_t Fosc);
    uint8_t ext_eeprom_read(uint8_t addr);
    uint8_t ext_eeprom_write(uint8_t addr, uint8_t data);
    void ext_eeprom_write_bytes(uint8_t addr_beg, uint8_t len, const void *data);
    void ext_eeprom_read_bytes(uint8_t addr_beg, uint8_t len, void *data);
    void ext_eeprom_clear_bytes(uint8_t addr_beg, uint8_t len);
    void ext_eeprom_deinit(void);
    
#ifdef	__cplusplus
}
#endif

#endif	/* EXT_EEPROM_INTERFACE_H */


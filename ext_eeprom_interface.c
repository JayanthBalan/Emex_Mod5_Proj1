
#include <xc.h>
#include "ext_eeprom_interface.h"
#include "I2C_Interface.h"

void ext_eeprom_init(uint32_t Fosc) {
    i2c_init(Fosc, 100000UL);
    
    return;
}

void ext_eeprom_clear_bytes(uint8_t addr_beg, uint8_t len) {    
    for(uint8_t iter = 0; iter < len; iter++) {
        ext_eeprom_write((addr_beg + iter), 0xFFU);
    }
    
    return;
}

void ext_eeprom_read_bytes(uint8_t addr_beg, uint8_t len, void *data) {
    uint8_t *data_tmp = (uint8_t*)data;
    
    for(uint8_t iter = 0; iter < len; iter++) {
        data_tmp[iter] = ext_eeprom_read((addr_beg + iter));
    }
    
    return;
}

void ext_eeprom_write_bytes(uint8_t addr_beg, uint8_t len, const void *data) {
    uint8_t *data_tmp = (uint8_t*)data;
    
    for(uint8_t iter = 0; iter < len; iter++) {
        ext_eeprom_write((addr_beg + iter), data_tmp[iter]);
    }
    
    return;
}

uint8_t ext_eeprom_read(uint8_t addr) {
    uint8_t ret = 0xFFU;

    if(i2c_start() != I2C_SUCCESS) {
        return 0xFFU;
    }

    if(i2c_write(EXT_EEPROM_ADDRESS << 1U) != I2C_SUCCESS) {
        i2c_stop();
        return 0xFFU;
    }

    if(i2c_write(addr) != I2C_SUCCESS) {
        i2c_stop();
        return 0xFFU;
    }

    if(i2c_restart() != I2C_SUCCESS) {
        i2c_stop();
        return 0xFFU;
    }

    if(i2c_write((EXT_EEPROM_ADDRESS << 1U) | 0x01U) != I2C_SUCCESS) {
        i2c_stop();
        return 0xFFU;
    }

    if(i2c_read(&ret, I2C_NACK) != I2C_SUCCESS) {
        i2c_stop();
        return 0xFFU;
    }

    i2c_stop();

    return ret;
}

uint8_t ext_eeprom_write(uint8_t addr, uint8_t data) {
    if(i2c_start() != I2C_SUCCESS) {
        return I2C_ERROR;
    }

    if(i2c_write(EXT_EEPROM_ADDRESS << 1U) != I2C_SUCCESS) {
        i2c_stop();
        return I2C_ERROR;
    }

    if(i2c_write(addr) != I2C_SUCCESS) {
        i2c_stop();
        return I2C_ERROR;
    }

    if(i2c_write(data) != I2C_SUCCESS) {
        i2c_stop();
        return I2C_ERROR;
    }

    if(i2c_stop() != I2C_SUCCESS) {
        return I2C_ERROR;
    }

    __delay_ms(10);

    return I2C_SUCCESS;
}

void ext_eeprom_deinit(void) {
    i2c_deinit();
    
    return;
}

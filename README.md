# Car Black Box

A PIC16F877A-based car black box system that records vehicle events along with their speed and timestamp. Logged data is stored in external EEPROM and can be viewed through the LCD interface.

## Features

- Monitor vehicle speed using ADC input.
- Track gear changes and collision events.
- Record event details with RTC timestamps.
- Store logs in AT24C02 external EEPROM.
- Password-protected menu.
- View and scroll through recorded events.
- Download all stored records through UART.
- Set RTC time through the keypad.
- Clear stored logs.
- Circular logging when EEPROM storage is full.

## Hardware

- PIC16F877A
- DS1307 RTC
- AT24C02 EEPROM
- 16x2 Character LCD
- Matrix Keypad
- Potentiometer for speed input

## Peripherals & Interfaces

- I2C – RTC and external EEPROM
- UART – Downloading stored records
- ADC – Speed input
- GPIO – LCD and keypad interfacing

## Tools

- MPLAB X IDE
- MPLAB XC8 Compiler
- PICSimLab

## Project Structure

The project uses separate peripheral interface modules for the LCD, keypad, ADC, I2C, RTC and external EEPROM.

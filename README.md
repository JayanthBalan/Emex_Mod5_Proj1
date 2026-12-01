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

## Controls

| Page | Key / Input | Function |
|---|---|---|
| Default | KEY0 | Gear up |
| | KEY1 | Gear down |
| | KEY2 | Trigger collision |
| | KEY3 | Open login page |
| | POT0 | Speed control |
| Login | KEY0 | Enter value 0 |
| | KEY1 | Enter value 1 |
| | KEY2 | Return to default page |
| Menu | KEY0 | Scroll down |
| | KEY1 | Select option |
| | KEY2 | Return to default page |
| Set Time | KEY0 | Increment value |
| | KEY1 | Move to next digit |
| | KEY2 | Enter / accept |
| | KEY3 | Decrement value |
| | KEY4 | Move to previous digit |
| | KEY5 | Cancel |
| Log View | KEY0 | Scroll up |
| | KEY1 | Scroll down |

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

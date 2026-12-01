# 1 "Main.c"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 295 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "D:\\MPLABX\\pic\\include/language_support.h" 1 3
# 2 "<built-in>" 2
# 1 "Main.c" 2
# 10 "Main.c"
# 1 "D:\\MPLABX\\pic\\include/xc.h" 1 3
# 18 "D:\\MPLABX\\pic\\include/xc.h" 3
extern const char __xc8_OPTIM_SPEED;

extern double __fpnormalize(double);


# 1 "D:\\MPLABX\\pic\\include\\c99/xc8debug.h" 1 3



# 1 "D:\\MPLABX\\pic\\include\\c99/stdlib.h" 1 3



# 1 "D:\\MPLABX\\pic\\include\\c99/musl_xc8.h" 1 3
# 5 "D:\\MPLABX\\pic\\include\\c99/stdlib.h" 2 3





# 1 "D:\\MPLABX\\pic\\include\\c99/features.h" 1 3
# 11 "D:\\MPLABX\\pic\\include\\c99/stdlib.h" 2 3
# 21 "D:\\MPLABX\\pic\\include\\c99/stdlib.h" 3
# 1 "D:\\MPLABX\\pic\\include\\c99/bits/alltypes.h" 1 3
# 24 "D:\\MPLABX\\pic\\include\\c99/bits/alltypes.h" 3
typedef long int wchar_t;
# 128 "D:\\MPLABX\\pic\\include\\c99/bits/alltypes.h" 3
typedef unsigned size_t;
# 174 "D:\\MPLABX\\pic\\include\\c99/bits/alltypes.h" 3
typedef __int24 int24_t;
# 210 "D:\\MPLABX\\pic\\include\\c99/bits/alltypes.h" 3
typedef __uint24 uint24_t;
# 22 "D:\\MPLABX\\pic\\include\\c99/stdlib.h" 2 3

int atoi (const char *);
long atol (const char *);



double atof (const char *);


float strtof (const char *restrict, char **restrict);
double strtod (const char *restrict, char **restrict);
long double strtold (const char *restrict, char **restrict);



long strtol (const char *restrict, char **restrict, int);
unsigned long strtoul (const char *restrict, char **restrict, int);





unsigned long __strtoxl(const char * s, char ** endptr, int base, char is_signed);
# 55 "D:\\MPLABX\\pic\\include\\c99/stdlib.h" 3
int rand (void);
void srand (unsigned);

void *malloc (size_t);
void *calloc (size_t, size_t);
void *realloc (void *, size_t);
void free (void *);

          void abort (void);
int atexit (void (*) (void));
          void exit (int);
          void _Exit (int);

void *bsearch (const void *, const void *, size_t, size_t, int (*)(const void *, const void *));







__attribute__((nonreentrant)) void qsort (void *, size_t, size_t, int (*)(const void *, const void *));

int abs (int);
long labs (long);




typedef struct { int quot, rem; } div_t;
typedef struct { long quot, rem; } ldiv_t;




div_t div (int, int);
ldiv_t ldiv (long, long);




typedef struct { unsigned int quot, rem; } udiv_t;
typedef struct { unsigned long quot, rem; } uldiv_t;
udiv_t udiv (unsigned int, unsigned int);
uldiv_t uldiv (unsigned long, unsigned long);
# 5 "D:\\MPLABX\\pic\\include\\c99/xc8debug.h" 2 3







#pragma intrinsic(__builtin_software_breakpoint)
extern void __builtin_software_breakpoint(void);
# 24 "D:\\MPLABX\\pic\\include/xc.h" 2 3
# 1 "D:\\MPLABX\\pic\\include/builtins.h" 1 3



# 1 "D:\\MPLABX\\pic\\include\\c99/stdint.h" 1 3
# 26 "D:\\MPLABX\\pic\\include\\c99/stdint.h" 3
# 1 "D:\\MPLABX\\pic\\include\\c99/bits/alltypes.h" 1 3
# 133 "D:\\MPLABX\\pic\\include\\c99/bits/alltypes.h" 3
typedef unsigned short uintptr_t;
# 148 "D:\\MPLABX\\pic\\include\\c99/bits/alltypes.h" 3
typedef short intptr_t;
# 164 "D:\\MPLABX\\pic\\include\\c99/bits/alltypes.h" 3
typedef signed char int8_t;




typedef short int16_t;
# 179 "D:\\MPLABX\\pic\\include\\c99/bits/alltypes.h" 3
typedef long int32_t;
# 192 "D:\\MPLABX\\pic\\include\\c99/bits/alltypes.h" 3
typedef int32_t intmax_t;







typedef unsigned char uint8_t;




typedef unsigned short uint16_t;
# 215 "D:\\MPLABX\\pic\\include\\c99/bits/alltypes.h" 3
typedef unsigned long uint32_t;
# 233 "D:\\MPLABX\\pic\\include\\c99/bits/alltypes.h" 3
typedef uint32_t uintmax_t;
# 27 "D:\\MPLABX\\pic\\include\\c99/stdint.h" 2 3

typedef int8_t int_fast8_t;




typedef int8_t int_least8_t;
typedef int16_t int_least16_t;

typedef int24_t int_least24_t;
typedef int24_t int_fast24_t;

typedef int32_t int_least32_t;




typedef uint8_t uint_fast8_t;




typedef uint8_t uint_least8_t;
typedef uint16_t uint_least16_t;

typedef uint24_t uint_least24_t;
typedef uint24_t uint_fast24_t;

typedef uint32_t uint_least32_t;
# 148 "D:\\MPLABX\\pic\\include\\c99/stdint.h" 3
# 1 "D:\\MPLABX\\pic\\include\\c99/bits/stdint.h" 1 3
typedef int16_t int_fast16_t;
typedef int32_t int_fast32_t;
typedef uint16_t uint_fast16_t;
typedef uint32_t uint_fast32_t;
# 149 "D:\\MPLABX\\pic\\include\\c99/stdint.h" 2 3
# 5 "D:\\MPLABX\\pic\\include/builtins.h" 2 3


#pragma intrinsic(__nop)
extern void __nop(void);
# 19 "D:\\MPLABX\\pic\\include/builtins.h" 3
#pragma intrinsic(_delay)
extern __attribute__((nonreentrant)) void _delay(uint32_t);
#pragma intrinsic(_delaywdt)
extern __attribute__((nonreentrant)) void _delaywdt(uint32_t);
# 25 "D:\\MPLABX\\pic\\include/xc.h" 2 3



# 1 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include/pic.h" 1 3



# 1 "D:\\MPLABX\\pic\\include/xc.h" 1 3
# 5 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include/pic.h" 2 3






# 1 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include/pic_chip_select.h" 1 3
# 350 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include/pic_chip_select.h" 3
# 1 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 1 3
# 36 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char INDF __attribute__((address(0x000)));

__asm("INDF equ 00h");




extern volatile unsigned char TMR0 __attribute__((address(0x001)));

__asm("TMR0 equ 01h");




extern volatile unsigned char PCL __attribute__((address(0x002)));

__asm("PCL equ 02h");




extern volatile unsigned char STATUS __attribute__((address(0x003)));

__asm("STATUS equ 03h");


typedef union {
    struct {
        unsigned C :1;
        unsigned DC :1;
        unsigned Z :1;
        unsigned nPD :1;
        unsigned nTO :1;
        unsigned RP :2;
        unsigned IRP :1;
    };
    struct {
        unsigned :5;
        unsigned RP0 :1;
        unsigned RP1 :1;
    };
    struct {
        unsigned CARRY :1;
        unsigned :1;
        unsigned ZERO :1;
    };
} STATUSbits_t;
extern volatile STATUSbits_t STATUSbits __attribute__((address(0x003)));
# 143 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char FSR __attribute__((address(0x004)));

__asm("FSR equ 04h");




extern volatile unsigned char PORTA __attribute__((address(0x005)));

__asm("PORTA equ 05h");


typedef union {
    struct {
        unsigned RA0 :1;
        unsigned RA1 :1;
        unsigned RA2 :1;
        unsigned RA3 :1;
        unsigned RA4 :1;
        unsigned RA5 :1;
    };
} PORTAbits_t;
extern volatile PORTAbits_t PORTAbits __attribute__((address(0x005)));
# 200 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char PORTB __attribute__((address(0x006)));

__asm("PORTB equ 06h");


typedef union {
    struct {
        unsigned RB0 :1;
        unsigned RB1 :1;
        unsigned RB2 :1;
        unsigned RB3 :1;
        unsigned RB4 :1;
        unsigned RB5 :1;
        unsigned RB6 :1;
        unsigned RB7 :1;
    };
} PORTBbits_t;
extern volatile PORTBbits_t PORTBbits __attribute__((address(0x006)));
# 262 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char PORTC __attribute__((address(0x007)));

__asm("PORTC equ 07h");


typedef union {
    struct {
        unsigned RC0 :1;
        unsigned RC1 :1;
        unsigned RC2 :1;
        unsigned RC3 :1;
        unsigned RC4 :1;
        unsigned RC5 :1;
        unsigned RC6 :1;
        unsigned RC7 :1;
    };
} PORTCbits_t;
extern volatile PORTCbits_t PORTCbits __attribute__((address(0x007)));
# 324 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char PORTD __attribute__((address(0x008)));

__asm("PORTD equ 08h");


typedef union {
    struct {
        unsigned RD0 :1;
        unsigned RD1 :1;
        unsigned RD2 :1;
        unsigned RD3 :1;
        unsigned RD4 :1;
        unsigned RD5 :1;
        unsigned RD6 :1;
        unsigned RD7 :1;
    };
} PORTDbits_t;
extern volatile PORTDbits_t PORTDbits __attribute__((address(0x008)));
# 386 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char PORTE __attribute__((address(0x009)));

__asm("PORTE equ 09h");


typedef union {
    struct {
        unsigned RE0 :1;
        unsigned RE1 :1;
        unsigned RE2 :1;
    };
} PORTEbits_t;
extern volatile PORTEbits_t PORTEbits __attribute__((address(0x009)));
# 418 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char PCLATH __attribute__((address(0x00A)));

__asm("PCLATH equ 0Ah");


typedef union {
    struct {
        unsigned PCLATH :5;
    };
} PCLATHbits_t;
extern volatile PCLATHbits_t PCLATHbits __attribute__((address(0x00A)));
# 438 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char INTCON __attribute__((address(0x00B)));

__asm("INTCON equ 0Bh");


typedef union {
    struct {
        unsigned RBIF :1;
        unsigned INTF :1;
        unsigned TMR0IF :1;
        unsigned RBIE :1;
        unsigned INTE :1;
        unsigned TMR0IE :1;
        unsigned PEIE :1;
        unsigned GIE :1;
    };
    struct {
        unsigned :2;
        unsigned T0IF :1;
        unsigned :2;
        unsigned T0IE :1;
    };
} INTCONbits_t;
extern volatile INTCONbits_t INTCONbits __attribute__((address(0x00B)));
# 516 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char PIR1 __attribute__((address(0x00C)));

__asm("PIR1 equ 0Ch");


typedef union {
    struct {
        unsigned TMR1IF :1;
        unsigned TMR2IF :1;
        unsigned CCP1IF :1;
        unsigned SSPIF :1;
        unsigned TXIF :1;
        unsigned RCIF :1;
        unsigned ADIF :1;
        unsigned PSPIF :1;
    };
} PIR1bits_t;
extern volatile PIR1bits_t PIR1bits __attribute__((address(0x00C)));
# 578 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char PIR2 __attribute__((address(0x00D)));

__asm("PIR2 equ 0Dh");


typedef union {
    struct {
        unsigned CCP2IF :1;
        unsigned :2;
        unsigned BCLIF :1;
        unsigned EEIF :1;
        unsigned :1;
        unsigned CMIF :1;
    };
} PIR2bits_t;
extern volatile PIR2bits_t PIR2bits __attribute__((address(0x00D)));
# 618 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned short TMR1 __attribute__((address(0x00E)));

__asm("TMR1 equ 0Eh");




extern volatile unsigned char TMR1L __attribute__((address(0x00E)));

__asm("TMR1L equ 0Eh");




extern volatile unsigned char TMR1H __attribute__((address(0x00F)));

__asm("TMR1H equ 0Fh");




extern volatile unsigned char T1CON __attribute__((address(0x010)));

__asm("T1CON equ 010h");


typedef union {
    struct {
        unsigned TMR1ON :1;
        unsigned TMR1CS :1;
        unsigned nT1SYNC :1;
        unsigned T1OSCEN :1;
        unsigned T1CKPS :2;
    };
    struct {
        unsigned :2;
        unsigned T1SYNC :1;
        unsigned :1;
        unsigned T1CKPS0 :1;
        unsigned T1CKPS1 :1;
    };
    struct {
        unsigned :2;
        unsigned T1INSYNC :1;
    };
} T1CONbits_t;
extern volatile T1CONbits_t T1CONbits __attribute__((address(0x010)));
# 714 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char TMR2 __attribute__((address(0x011)));

__asm("TMR2 equ 011h");




extern volatile unsigned char T2CON __attribute__((address(0x012)));

__asm("T2CON equ 012h");


typedef union {
    struct {
        unsigned T2CKPS :2;
        unsigned TMR2ON :1;
        unsigned TOUTPS :4;
    };
    struct {
        unsigned T2CKPS0 :1;
        unsigned T2CKPS1 :1;
        unsigned :1;
        unsigned TOUTPS0 :1;
        unsigned TOUTPS1 :1;
        unsigned TOUTPS2 :1;
        unsigned TOUTPS3 :1;
    };
} T2CONbits_t;
extern volatile T2CONbits_t T2CONbits __attribute__((address(0x012)));
# 792 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char SSPBUF __attribute__((address(0x013)));

__asm("SSPBUF equ 013h");




extern volatile unsigned char SSPCON __attribute__((address(0x014)));

__asm("SSPCON equ 014h");


typedef union {
    struct {
        unsigned SSPM :4;
        unsigned CKP :1;
        unsigned SSPEN :1;
        unsigned SSPOV :1;
        unsigned WCOL :1;
    };
    struct {
        unsigned SSPM0 :1;
        unsigned SSPM1 :1;
        unsigned SSPM2 :1;
        unsigned SSPM3 :1;
    };
} SSPCONbits_t;
extern volatile SSPCONbits_t SSPCONbits __attribute__((address(0x014)));
# 869 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned short CCPR1 __attribute__((address(0x015)));

__asm("CCPR1 equ 015h");




extern volatile unsigned char CCPR1L __attribute__((address(0x015)));

__asm("CCPR1L equ 015h");




extern volatile unsigned char CCPR1H __attribute__((address(0x016)));

__asm("CCPR1H equ 016h");




extern volatile unsigned char CCP1CON __attribute__((address(0x017)));

__asm("CCP1CON equ 017h");


typedef union {
    struct {
        unsigned CCP1M :4;
        unsigned CCP1Y :1;
        unsigned CCP1X :1;
    };
    struct {
        unsigned CCP1M0 :1;
        unsigned CCP1M1 :1;
        unsigned CCP1M2 :1;
        unsigned CCP1M3 :1;
    };
} CCP1CONbits_t;
extern volatile CCP1CONbits_t CCP1CONbits __attribute__((address(0x017)));
# 948 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char RCSTA __attribute__((address(0x018)));

__asm("RCSTA equ 018h");


typedef union {
    struct {
        unsigned RX9D :1;
        unsigned OERR :1;
        unsigned FERR :1;
        unsigned ADDEN :1;
        unsigned CREN :1;
        unsigned SREN :1;
        unsigned RX9 :1;
        unsigned SPEN :1;
    };
    struct {
        unsigned RCD8 :1;
        unsigned :5;
        unsigned RC9 :1;
    };
    struct {
        unsigned :6;
        unsigned nRC8 :1;
    };
    struct {
        unsigned :6;
        unsigned RC8_9 :1;
    };
} RCSTAbits_t;
extern volatile RCSTAbits_t RCSTAbits __attribute__((address(0x018)));
# 1043 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char TXREG __attribute__((address(0x019)));

__asm("TXREG equ 019h");




extern volatile unsigned char RCREG __attribute__((address(0x01A)));

__asm("RCREG equ 01Ah");




extern volatile unsigned short CCPR2 __attribute__((address(0x01B)));

__asm("CCPR2 equ 01Bh");




extern volatile unsigned char CCPR2L __attribute__((address(0x01B)));

__asm("CCPR2L equ 01Bh");




extern volatile unsigned char CCPR2H __attribute__((address(0x01C)));

__asm("CCPR2H equ 01Ch");




extern volatile unsigned char CCP2CON __attribute__((address(0x01D)));

__asm("CCP2CON equ 01Dh");


typedef union {
    struct {
        unsigned CCP2M :4;
        unsigned CCP2Y :1;
        unsigned CCP2X :1;
    };
    struct {
        unsigned CCP2M0 :1;
        unsigned CCP2M1 :1;
        unsigned CCP2M2 :1;
        unsigned CCP2M3 :1;
    };
} CCP2CONbits_t;
extern volatile CCP2CONbits_t CCP2CONbits __attribute__((address(0x01D)));
# 1136 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char ADRESH __attribute__((address(0x01E)));

__asm("ADRESH equ 01Eh");




extern volatile unsigned char ADCON0 __attribute__((address(0x01F)));

__asm("ADCON0 equ 01Fh");


typedef union {
    struct {
        unsigned ADON :1;
        unsigned :1;
        unsigned GO_nDONE :1;
        unsigned CHS :3;
        unsigned ADCS :2;
    };
    struct {
        unsigned :2;
        unsigned GO :1;
        unsigned CHS0 :1;
        unsigned CHS1 :1;
        unsigned CHS2 :1;
        unsigned ADCS0 :1;
        unsigned ADCS1 :1;
    };
    struct {
        unsigned :2;
        unsigned nDONE :1;
    };
    struct {
        unsigned :2;
        unsigned GO_DONE :1;
    };
} ADCON0bits_t;
extern volatile ADCON0bits_t ADCON0bits __attribute__((address(0x01F)));
# 1239 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char OPTION_REG __attribute__((address(0x081)));

__asm("OPTION_REG equ 081h");


typedef union {
    struct {
        unsigned PS :3;
        unsigned PSA :1;
        unsigned T0SE :1;
        unsigned T0CS :1;
        unsigned INTEDG :1;
        unsigned nRBPU :1;
    };
    struct {
        unsigned PS0 :1;
        unsigned PS1 :1;
        unsigned PS2 :1;
    };
} OPTION_REGbits_t;
extern volatile OPTION_REGbits_t OPTION_REGbits __attribute__((address(0x081)));
# 1309 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char TRISA __attribute__((address(0x085)));

__asm("TRISA equ 085h");


typedef union {
    struct {
        unsigned TRISA0 :1;
        unsigned TRISA1 :1;
        unsigned TRISA2 :1;
        unsigned TRISA3 :1;
        unsigned TRISA4 :1;
        unsigned TRISA5 :1;
    };
} TRISAbits_t;
extern volatile TRISAbits_t TRISAbits __attribute__((address(0x085)));
# 1359 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char TRISB __attribute__((address(0x086)));

__asm("TRISB equ 086h");


typedef union {
    struct {
        unsigned TRISB0 :1;
        unsigned TRISB1 :1;
        unsigned TRISB2 :1;
        unsigned TRISB3 :1;
        unsigned TRISB4 :1;
        unsigned TRISB5 :1;
        unsigned TRISB6 :1;
        unsigned TRISB7 :1;
    };
} TRISBbits_t;
extern volatile TRISBbits_t TRISBbits __attribute__((address(0x086)));
# 1421 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char TRISC __attribute__((address(0x087)));

__asm("TRISC equ 087h");


typedef union {
    struct {
        unsigned TRISC0 :1;
        unsigned TRISC1 :1;
        unsigned TRISC2 :1;
        unsigned TRISC3 :1;
        unsigned TRISC4 :1;
        unsigned TRISC5 :1;
        unsigned TRISC6 :1;
        unsigned TRISC7 :1;
    };
} TRISCbits_t;
extern volatile TRISCbits_t TRISCbits __attribute__((address(0x087)));
# 1483 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char TRISD __attribute__((address(0x088)));

__asm("TRISD equ 088h");


typedef union {
    struct {
        unsigned TRISD0 :1;
        unsigned TRISD1 :1;
        unsigned TRISD2 :1;
        unsigned TRISD3 :1;
        unsigned TRISD4 :1;
        unsigned TRISD5 :1;
        unsigned TRISD6 :1;
        unsigned TRISD7 :1;
    };
} TRISDbits_t;
extern volatile TRISDbits_t TRISDbits __attribute__((address(0x088)));
# 1545 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char TRISE __attribute__((address(0x089)));

__asm("TRISE equ 089h");


typedef union {
    struct {
        unsigned TRISE0 :1;
        unsigned TRISE1 :1;
        unsigned TRISE2 :1;
        unsigned :1;
        unsigned PSPMODE :1;
        unsigned IBOV :1;
        unsigned OBF :1;
        unsigned IBF :1;
    };
} TRISEbits_t;
extern volatile TRISEbits_t TRISEbits __attribute__((address(0x089)));
# 1602 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char PIE1 __attribute__((address(0x08C)));

__asm("PIE1 equ 08Ch");


typedef union {
    struct {
        unsigned TMR1IE :1;
        unsigned TMR2IE :1;
        unsigned CCP1IE :1;
        unsigned SSPIE :1;
        unsigned TXIE :1;
        unsigned RCIE :1;
        unsigned ADIE :1;
        unsigned PSPIE :1;
    };
} PIE1bits_t;
extern volatile PIE1bits_t PIE1bits __attribute__((address(0x08C)));
# 1664 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char PIE2 __attribute__((address(0x08D)));

__asm("PIE2 equ 08Dh");


typedef union {
    struct {
        unsigned CCP2IE :1;
        unsigned :2;
        unsigned BCLIE :1;
        unsigned EEIE :1;
        unsigned :1;
        unsigned CMIE :1;
    };
} PIE2bits_t;
extern volatile PIE2bits_t PIE2bits __attribute__((address(0x08D)));
# 1704 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char PCON __attribute__((address(0x08E)));

__asm("PCON equ 08Eh");


typedef union {
    struct {
        unsigned nBOR :1;
        unsigned nPOR :1;
    };
    struct {
        unsigned nBO :1;
    };
} PCONbits_t;
extern volatile PCONbits_t PCONbits __attribute__((address(0x08E)));
# 1738 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char SSPCON2 __attribute__((address(0x091)));

__asm("SSPCON2 equ 091h");


typedef union {
    struct {
        unsigned SEN :1;
        unsigned RSEN :1;
        unsigned PEN :1;
        unsigned RCEN :1;
        unsigned ACKEN :1;
        unsigned ACKDT :1;
        unsigned ACKSTAT :1;
        unsigned GCEN :1;
    };
} SSPCON2bits_t;
extern volatile SSPCON2bits_t SSPCON2bits __attribute__((address(0x091)));
# 1800 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char PR2 __attribute__((address(0x092)));

__asm("PR2 equ 092h");




extern volatile unsigned char SSPADD __attribute__((address(0x093)));

__asm("SSPADD equ 093h");




extern volatile unsigned char SSPSTAT __attribute__((address(0x094)));

__asm("SSPSTAT equ 094h");


typedef union {
    struct {
        unsigned BF :1;
        unsigned UA :1;
        unsigned R_nW :1;
        unsigned S :1;
        unsigned P :1;
        unsigned D_nA :1;
        unsigned CKE :1;
        unsigned SMP :1;
    };
    struct {
        unsigned :2;
        unsigned R :1;
        unsigned :2;
        unsigned D :1;
    };
    struct {
        unsigned :2;
        unsigned I2C_READ :1;
        unsigned I2C_START :1;
        unsigned I2C_STOP :1;
        unsigned I2C_DATA :1;
    };
    struct {
        unsigned :2;
        unsigned nW :1;
        unsigned :2;
        unsigned nA :1;
    };
    struct {
        unsigned :2;
        unsigned nWRITE :1;
        unsigned :2;
        unsigned nADDRESS :1;
    };
    struct {
        unsigned :2;
        unsigned R_W :1;
        unsigned :2;
        unsigned D_A :1;
    };
    struct {
        unsigned :2;
        unsigned READ_WRITE :1;
        unsigned :2;
        unsigned DATA_ADDRESS :1;
    };
} SSPSTATbits_t;
extern volatile SSPSTATbits_t SSPSTATbits __attribute__((address(0x094)));
# 1983 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char TXSTA __attribute__((address(0x098)));

__asm("TXSTA equ 098h");


typedef union {
    struct {
        unsigned TX9D :1;
        unsigned TRMT :1;
        unsigned BRGH :1;
        unsigned :1;
        unsigned SYNC :1;
        unsigned TXEN :1;
        unsigned TX9 :1;
        unsigned CSRC :1;
    };
    struct {
        unsigned TXD8 :1;
        unsigned :5;
        unsigned nTX8 :1;
    };
    struct {
        unsigned :6;
        unsigned TX8_9 :1;
    };
} TXSTAbits_t;
extern volatile TXSTAbits_t TXSTAbits __attribute__((address(0x098)));
# 2064 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char SPBRG __attribute__((address(0x099)));

__asm("SPBRG equ 099h");




extern volatile unsigned char CMCON __attribute__((address(0x09C)));

__asm("CMCON equ 09Ch");


typedef union {
    struct {
        unsigned CM :3;
        unsigned CIS :1;
        unsigned C1INV :1;
        unsigned C2INV :1;
        unsigned C1OUT :1;
        unsigned C2OUT :1;
    };
    struct {
        unsigned CM0 :1;
        unsigned CM1 :1;
        unsigned CM2 :1;
    };
} CMCONbits_t;
extern volatile CMCONbits_t CMCONbits __attribute__((address(0x09C)));
# 2141 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char CVRCON __attribute__((address(0x09D)));

__asm("CVRCON equ 09Dh");


typedef union {
    struct {
        unsigned CVR :4;
        unsigned :1;
        unsigned CVRR :1;
        unsigned CVROE :1;
        unsigned CVREN :1;
    };
    struct {
        unsigned CVR0 :1;
        unsigned CVR1 :1;
        unsigned CVR2 :1;
        unsigned CVR3 :1;
    };
} CVRCONbits_t;
extern volatile CVRCONbits_t CVRCONbits __attribute__((address(0x09D)));
# 2206 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char ADRESL __attribute__((address(0x09E)));

__asm("ADRESL equ 09Eh");




extern volatile unsigned char ADCON1 __attribute__((address(0x09F)));

__asm("ADCON1 equ 09Fh");


typedef union {
    struct {
        unsigned PCFG :4;
        unsigned :2;
        unsigned ADCS2 :1;
        unsigned ADFM :1;
    };
    struct {
        unsigned PCFG0 :1;
        unsigned PCFG1 :1;
        unsigned PCFG2 :1;
        unsigned PCFG3 :1;
    };
} ADCON1bits_t;
extern volatile ADCON1bits_t ADCON1bits __attribute__((address(0x09F)));
# 2272 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char EEDATA __attribute__((address(0x10C)));

__asm("EEDATA equ 010Ch");




extern volatile unsigned char EEADR __attribute__((address(0x10D)));

__asm("EEADR equ 010Dh");




extern volatile unsigned char EEDATH __attribute__((address(0x10E)));

__asm("EEDATH equ 010Eh");




extern volatile unsigned char EEADRH __attribute__((address(0x10F)));

__asm("EEADRH equ 010Fh");




extern volatile unsigned char EECON1 __attribute__((address(0x18C)));

__asm("EECON1 equ 018Ch");


typedef union {
    struct {
        unsigned RD :1;
        unsigned WR :1;
        unsigned WREN :1;
        unsigned WRERR :1;
        unsigned :3;
        unsigned EEPGD :1;
    };
} EECON1bits_t;
extern volatile EECON1bits_t EECON1bits __attribute__((address(0x18C)));
# 2345 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile unsigned char EECON2 __attribute__((address(0x18D)));

__asm("EECON2 equ 018Dh");
# 2362 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include\\proc/pic16f877a.h" 3
extern volatile __bit ACKDT __attribute__((address(0x48D)));


extern volatile __bit ACKEN __attribute__((address(0x48C)));


extern volatile __bit ACKSTAT __attribute__((address(0x48E)));


extern volatile __bit ADCS0 __attribute__((address(0xFE)));


extern volatile __bit ADCS1 __attribute__((address(0xFF)));


extern volatile __bit ADCS2 __attribute__((address(0x4FE)));


extern volatile __bit ADDEN __attribute__((address(0xC3)));


extern volatile __bit ADFM __attribute__((address(0x4FF)));


extern volatile __bit ADIE __attribute__((address(0x466)));


extern volatile __bit ADIF __attribute__((address(0x66)));


extern volatile __bit ADON __attribute__((address(0xF8)));


extern volatile __bit BCLIE __attribute__((address(0x46B)));


extern volatile __bit BCLIF __attribute__((address(0x6B)));


extern volatile __bit BF __attribute__((address(0x4A0)));


extern volatile __bit BRGH __attribute__((address(0x4C2)));


extern volatile __bit C1INV __attribute__((address(0x4E4)));


extern volatile __bit C1OUT __attribute__((address(0x4E6)));


extern volatile __bit C2INV __attribute__((address(0x4E5)));


extern volatile __bit C2OUT __attribute__((address(0x4E7)));


extern volatile __bit CARRY __attribute__((address(0x18)));


extern volatile __bit CCP1IE __attribute__((address(0x462)));


extern volatile __bit CCP1IF __attribute__((address(0x62)));


extern volatile __bit CCP1M0 __attribute__((address(0xB8)));


extern volatile __bit CCP1M1 __attribute__((address(0xB9)));


extern volatile __bit CCP1M2 __attribute__((address(0xBA)));


extern volatile __bit CCP1M3 __attribute__((address(0xBB)));


extern volatile __bit CCP1X __attribute__((address(0xBD)));


extern volatile __bit CCP1Y __attribute__((address(0xBC)));


extern volatile __bit CCP2IE __attribute__((address(0x468)));


extern volatile __bit CCP2IF __attribute__((address(0x68)));


extern volatile __bit CCP2M0 __attribute__((address(0xE8)));


extern volatile __bit CCP2M1 __attribute__((address(0xE9)));


extern volatile __bit CCP2M2 __attribute__((address(0xEA)));


extern volatile __bit CCP2M3 __attribute__((address(0xEB)));


extern volatile __bit CCP2X __attribute__((address(0xED)));


extern volatile __bit CCP2Y __attribute__((address(0xEC)));


extern volatile __bit CHS0 __attribute__((address(0xFB)));


extern volatile __bit CHS1 __attribute__((address(0xFC)));


extern volatile __bit CHS2 __attribute__((address(0xFD)));


extern volatile __bit CIS __attribute__((address(0x4E3)));


extern volatile __bit CKE __attribute__((address(0x4A6)));


extern volatile __bit CKP __attribute__((address(0xA4)));


extern volatile __bit CM0 __attribute__((address(0x4E0)));


extern volatile __bit CM1 __attribute__((address(0x4E1)));


extern volatile __bit CM2 __attribute__((address(0x4E2)));


extern volatile __bit CMIE __attribute__((address(0x46E)));


extern volatile __bit CMIF __attribute__((address(0x6E)));


extern volatile __bit CREN __attribute__((address(0xC4)));


extern volatile __bit CSRC __attribute__((address(0x4C7)));


extern volatile __bit CVR0 __attribute__((address(0x4E8)));


extern volatile __bit CVR1 __attribute__((address(0x4E9)));


extern volatile __bit CVR2 __attribute__((address(0x4EA)));


extern volatile __bit CVR3 __attribute__((address(0x4EB)));


extern volatile __bit CVREN __attribute__((address(0x4EF)));


extern volatile __bit CVROE __attribute__((address(0x4EE)));


extern volatile __bit CVRR __attribute__((address(0x4ED)));


extern volatile __bit DATA_ADDRESS __attribute__((address(0x4A5)));


extern volatile __bit DC __attribute__((address(0x19)));


extern volatile __bit D_A __attribute__((address(0x4A5)));


extern volatile __bit D_nA __attribute__((address(0x4A5)));


extern volatile __bit EEIE __attribute__((address(0x46C)));


extern volatile __bit EEIF __attribute__((address(0x6C)));


extern volatile __bit EEPGD __attribute__((address(0xC67)));


extern volatile __bit FERR __attribute__((address(0xC2)));


extern volatile __bit GCEN __attribute__((address(0x48F)));


extern volatile __bit GIE __attribute__((address(0x5F)));


extern volatile __bit GO __attribute__((address(0xFA)));


extern volatile __bit GO_DONE __attribute__((address(0xFA)));


extern volatile __bit GO_nDONE __attribute__((address(0xFA)));


extern volatile __bit I2C_DATA __attribute__((address(0x4A5)));


extern volatile __bit I2C_READ __attribute__((address(0x4A2)));


extern volatile __bit I2C_START __attribute__((address(0x4A3)));


extern volatile __bit I2C_STOP __attribute__((address(0x4A4)));


extern volatile __bit IBF __attribute__((address(0x44F)));


extern volatile __bit IBOV __attribute__((address(0x44D)));


extern volatile __bit INTE __attribute__((address(0x5C)));


extern volatile __bit INTEDG __attribute__((address(0x40E)));


extern volatile __bit INTF __attribute__((address(0x59)));


extern volatile __bit IRP __attribute__((address(0x1F)));


extern volatile __bit OBF __attribute__((address(0x44E)));


extern volatile __bit OERR __attribute__((address(0xC1)));


extern volatile __bit PCFG0 __attribute__((address(0x4F8)));


extern volatile __bit PCFG1 __attribute__((address(0x4F9)));


extern volatile __bit PCFG2 __attribute__((address(0x4FA)));


extern volatile __bit PCFG3 __attribute__((address(0x4FB)));


extern volatile __bit PEIE __attribute__((address(0x5E)));


extern volatile __bit PEN __attribute__((address(0x48A)));


extern volatile __bit PS0 __attribute__((address(0x408)));


extern volatile __bit PS1 __attribute__((address(0x409)));


extern volatile __bit PS2 __attribute__((address(0x40A)));


extern volatile __bit PSA __attribute__((address(0x40B)));


extern volatile __bit PSPIE __attribute__((address(0x467)));


extern volatile __bit PSPIF __attribute__((address(0x67)));


extern volatile __bit PSPMODE __attribute__((address(0x44C)));


extern volatile __bit RA0 __attribute__((address(0x28)));


extern volatile __bit RA1 __attribute__((address(0x29)));


extern volatile __bit RA2 __attribute__((address(0x2A)));


extern volatile __bit RA3 __attribute__((address(0x2B)));


extern volatile __bit RA4 __attribute__((address(0x2C)));


extern volatile __bit RA5 __attribute__((address(0x2D)));


extern volatile __bit RB0 __attribute__((address(0x30)));


extern volatile __bit RB1 __attribute__((address(0x31)));


extern volatile __bit RB2 __attribute__((address(0x32)));


extern volatile __bit RB3 __attribute__((address(0x33)));


extern volatile __bit RB4 __attribute__((address(0x34)));


extern volatile __bit RB5 __attribute__((address(0x35)));


extern volatile __bit RB6 __attribute__((address(0x36)));


extern volatile __bit RB7 __attribute__((address(0x37)));


extern volatile __bit RBIE __attribute__((address(0x5B)));


extern volatile __bit RBIF __attribute__((address(0x58)));


extern volatile __bit RC0 __attribute__((address(0x38)));


extern volatile __bit RC1 __attribute__((address(0x39)));


extern volatile __bit RC2 __attribute__((address(0x3A)));


extern volatile __bit RC3 __attribute__((address(0x3B)));


extern volatile __bit RC4 __attribute__((address(0x3C)));


extern volatile __bit RC5 __attribute__((address(0x3D)));


extern volatile __bit RC6 __attribute__((address(0x3E)));


extern volatile __bit RC7 __attribute__((address(0x3F)));


extern volatile __bit RC8_9 __attribute__((address(0xC6)));


extern volatile __bit RC9 __attribute__((address(0xC6)));


extern volatile __bit RCD8 __attribute__((address(0xC0)));


extern volatile __bit RCEN __attribute__((address(0x48B)));


extern volatile __bit RCIE __attribute__((address(0x465)));


extern volatile __bit RCIF __attribute__((address(0x65)));


extern volatile __bit RD __attribute__((address(0xC60)));


extern volatile __bit RD0 __attribute__((address(0x40)));


extern volatile __bit RD1 __attribute__((address(0x41)));


extern volatile __bit RD2 __attribute__((address(0x42)));


extern volatile __bit RD3 __attribute__((address(0x43)));


extern volatile __bit RD4 __attribute__((address(0x44)));


extern volatile __bit RD5 __attribute__((address(0x45)));


extern volatile __bit RD6 __attribute__((address(0x46)));


extern volatile __bit RD7 __attribute__((address(0x47)));


extern volatile __bit RE0 __attribute__((address(0x48)));


extern volatile __bit RE1 __attribute__((address(0x49)));


extern volatile __bit RE2 __attribute__((address(0x4A)));


extern volatile __bit READ_WRITE __attribute__((address(0x4A2)));


extern volatile __bit RP0 __attribute__((address(0x1D)));


extern volatile __bit RP1 __attribute__((address(0x1E)));


extern volatile __bit RSEN __attribute__((address(0x489)));


extern volatile __bit RX9 __attribute__((address(0xC6)));


extern volatile __bit RX9D __attribute__((address(0xC0)));


extern volatile __bit R_W __attribute__((address(0x4A2)));


extern volatile __bit R_nW __attribute__((address(0x4A2)));


extern volatile __bit SEN __attribute__((address(0x488)));


extern volatile __bit SMP __attribute__((address(0x4A7)));


extern volatile __bit SPEN __attribute__((address(0xC7)));


extern volatile __bit SREN __attribute__((address(0xC5)));


extern volatile __bit SSPEN __attribute__((address(0xA5)));


extern volatile __bit SSPIE __attribute__((address(0x463)));


extern volatile __bit SSPIF __attribute__((address(0x63)));


extern volatile __bit SSPM0 __attribute__((address(0xA0)));


extern volatile __bit SSPM1 __attribute__((address(0xA1)));


extern volatile __bit SSPM2 __attribute__((address(0xA2)));


extern volatile __bit SSPM3 __attribute__((address(0xA3)));


extern volatile __bit SSPOV __attribute__((address(0xA6)));


extern volatile __bit SYNC __attribute__((address(0x4C4)));


extern volatile __bit T0CS __attribute__((address(0x40D)));


extern volatile __bit T0IE __attribute__((address(0x5D)));


extern volatile __bit T0IF __attribute__((address(0x5A)));


extern volatile __bit T0SE __attribute__((address(0x40C)));


extern volatile __bit T1CKPS0 __attribute__((address(0x84)));


extern volatile __bit T1CKPS1 __attribute__((address(0x85)));


extern volatile __bit T1INSYNC __attribute__((address(0x82)));


extern volatile __bit T1OSCEN __attribute__((address(0x83)));


extern volatile __bit T1SYNC __attribute__((address(0x82)));


extern volatile __bit T2CKPS0 __attribute__((address(0x90)));


extern volatile __bit T2CKPS1 __attribute__((address(0x91)));


extern volatile __bit TMR0IE __attribute__((address(0x5D)));


extern volatile __bit TMR0IF __attribute__((address(0x5A)));


extern volatile __bit TMR1CS __attribute__((address(0x81)));


extern volatile __bit TMR1IE __attribute__((address(0x460)));


extern volatile __bit TMR1IF __attribute__((address(0x60)));


extern volatile __bit TMR1ON __attribute__((address(0x80)));


extern volatile __bit TMR2IE __attribute__((address(0x461)));


extern volatile __bit TMR2IF __attribute__((address(0x61)));


extern volatile __bit TMR2ON __attribute__((address(0x92)));


extern volatile __bit TOUTPS0 __attribute__((address(0x93)));


extern volatile __bit TOUTPS1 __attribute__((address(0x94)));


extern volatile __bit TOUTPS2 __attribute__((address(0x95)));


extern volatile __bit TOUTPS3 __attribute__((address(0x96)));


extern volatile __bit TRISA0 __attribute__((address(0x428)));


extern volatile __bit TRISA1 __attribute__((address(0x429)));


extern volatile __bit TRISA2 __attribute__((address(0x42A)));


extern volatile __bit TRISA3 __attribute__((address(0x42B)));


extern volatile __bit TRISA4 __attribute__((address(0x42C)));


extern volatile __bit TRISA5 __attribute__((address(0x42D)));


extern volatile __bit TRISB0 __attribute__((address(0x430)));


extern volatile __bit TRISB1 __attribute__((address(0x431)));


extern volatile __bit TRISB2 __attribute__((address(0x432)));


extern volatile __bit TRISB3 __attribute__((address(0x433)));


extern volatile __bit TRISB4 __attribute__((address(0x434)));


extern volatile __bit TRISB5 __attribute__((address(0x435)));


extern volatile __bit TRISB6 __attribute__((address(0x436)));


extern volatile __bit TRISB7 __attribute__((address(0x437)));


extern volatile __bit TRISC0 __attribute__((address(0x438)));


extern volatile __bit TRISC1 __attribute__((address(0x439)));


extern volatile __bit TRISC2 __attribute__((address(0x43A)));


extern volatile __bit TRISC3 __attribute__((address(0x43B)));


extern volatile __bit TRISC4 __attribute__((address(0x43C)));


extern volatile __bit TRISC5 __attribute__((address(0x43D)));


extern volatile __bit TRISC6 __attribute__((address(0x43E)));


extern volatile __bit TRISC7 __attribute__((address(0x43F)));


extern volatile __bit TRISD0 __attribute__((address(0x440)));


extern volatile __bit TRISD1 __attribute__((address(0x441)));


extern volatile __bit TRISD2 __attribute__((address(0x442)));


extern volatile __bit TRISD3 __attribute__((address(0x443)));


extern volatile __bit TRISD4 __attribute__((address(0x444)));


extern volatile __bit TRISD5 __attribute__((address(0x445)));


extern volatile __bit TRISD6 __attribute__((address(0x446)));


extern volatile __bit TRISD7 __attribute__((address(0x447)));


extern volatile __bit TRISE0 __attribute__((address(0x448)));


extern volatile __bit TRISE1 __attribute__((address(0x449)));


extern volatile __bit TRISE2 __attribute__((address(0x44A)));


extern volatile __bit TRMT __attribute__((address(0x4C1)));


extern volatile __bit TX8_9 __attribute__((address(0x4C6)));


extern volatile __bit TX9 __attribute__((address(0x4C6)));


extern volatile __bit TX9D __attribute__((address(0x4C0)));


extern volatile __bit TXD8 __attribute__((address(0x4C0)));


extern volatile __bit TXEN __attribute__((address(0x4C5)));


extern volatile __bit TXIE __attribute__((address(0x464)));


extern volatile __bit TXIF __attribute__((address(0x64)));


extern volatile __bit UA __attribute__((address(0x4A1)));


extern volatile __bit WCOL __attribute__((address(0xA7)));


extern volatile __bit WR __attribute__((address(0xC61)));


extern volatile __bit WREN __attribute__((address(0xC62)));


extern volatile __bit WRERR __attribute__((address(0xC63)));


extern volatile __bit ZERO __attribute__((address(0x1A)));


extern volatile __bit nA __attribute__((address(0x4A5)));


extern volatile __bit nADDRESS __attribute__((address(0x4A5)));


extern volatile __bit nBO __attribute__((address(0x470)));


extern volatile __bit nBOR __attribute__((address(0x470)));


extern volatile __bit nDONE __attribute__((address(0xFA)));


extern volatile __bit nPD __attribute__((address(0x1B)));


extern volatile __bit nPOR __attribute__((address(0x471)));


extern volatile __bit nRBPU __attribute__((address(0x40F)));


extern volatile __bit nRC8 __attribute__((address(0xC6)));


extern volatile __bit nT1SYNC __attribute__((address(0x82)));


extern volatile __bit nTO __attribute__((address(0x1C)));


extern volatile __bit nTX8 __attribute__((address(0x4C6)));


extern volatile __bit nW __attribute__((address(0x4A2)));


extern volatile __bit nWRITE __attribute__((address(0x4A2)));
# 351 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include/pic_chip_select.h" 2 3
# 12 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include/pic.h" 2 3
# 60 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include/pic.h" 3
__attribute__((__unsupported__("The " "FLASH_READ" " macro function is no longer supported. Please use the MPLAB X MCC."))) unsigned char __flash_read(unsigned short addr);

__attribute__((__unsupported__("The " "FLASH_WRITE" " macro function is no longer supported. Please use the MPLAB X MCC."))) void __flash_write(unsigned short addr, unsigned short data);

__attribute__((__unsupported__("The " "FLASH_ERASE" " macro function is no longer supported. Please use the MPLAB X MCC."))) void __flash_erase(unsigned short addr);



# 1 "D:\\MPLABX\\pic\\include/eeprom_routines.h" 1 3
# 114 "D:\\MPLABX\\pic\\include/eeprom_routines.h" 3
extern void eeprom_write(unsigned char addr, unsigned char value);
extern unsigned char eeprom_read(unsigned char addr);
# 69 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include/pic.h" 2 3
# 103 "D:/MPLABX/packs/Microchip/PIC16Fxxx_DFP/1.8.167/xc8\\pic\\include/pic.h" 3
extern __bank0 unsigned char __resetbits;
extern __bank0 __bit __powerdown;
extern __bank0 __bit __timeout;
# 29 "D:\\MPLABX\\pic\\include/xc.h" 2 3
# 11 "Main.c" 2



#pragma config WDTE=OFF

# 1 "./ADC_Interface.h" 1
# 47 "./ADC_Interface.h"
    void adc_init(void);
    uint16_t adc_read(uint8_t channel);
    void adc_deinit(void);
# 17 "Main.c" 2
# 1 "./CLCD_Interface.h" 1
# 40 "./CLCD_Interface.h"
    void CLCD_init(uint8_t cursorS, uint8_t cursorID, uint8_t disp, uint8_t cursor, uint8_t blink);
    void writeCLCD(uint8_t info, uint8_t mode);
    void writeStringCLCD(const unsigned char *string, uint8_t start_Addr);
    void writeCharCLCD(unsigned char data, uint8_t addr);
    void displayOptionsCLCD(uint8_t disp, uint8_t cursor, uint8_t blink);
    void cursorReturnCLCD(void);
    void clearCLCD(void);
    void CLCD_deinit(void);
# 18 "Main.c" 2
# 1 "./I2C_Interface.h" 1
# 28 "./I2C_Interface.h"
    void i2c_init(uint32_t Fosc, uint32_t SCL_Freq);

    uint8_t i2c_start(void);
    uint8_t i2c_restart(void);
    uint8_t i2c_stop(void);

    uint8_t i2c_write(uint8_t data);
    uint8_t i2c_read(uint8_t *data, uint8_t ack);

    uint8_t i2c_writeBytes(uint8_t slave_addr, const uint8_t *data, uint8_t size);
    uint8_t i2c_readBytes(uint8_t slave_addr, uint8_t *data, uint8_t size);

    void i2c_deinit(void);
# 19 "Main.c" 2
# 1 "./Keypad_Scanner.h" 1
# 36 "./Keypad_Scanner.h"
    void keypad_keys_init(uint16_t sel_keys);
    uint16_t scanKeys_keypad_block(uint8_t scanType, uint8_t block_delay_ms);
    void keypad_keys_deinit(void);
# 20 "Main.c" 2
# 1 "./rtc_interface.h" 1
# 16 "./rtc_interface.h"
typedef struct _rtc_time {
    uint8_t seconds;
    uint8_t minutes;
    uint8_t hours;
} rtc_time_t;





    uint8_t rtc_init(uint32_t Fosc, const char *time);
    rtc_time_t rtc_gettime(void);
    void rtc_deinit(void);
    uint8_t rtc_reinit(uint32_t Fosc, const char *time);
# 21 "Main.c" 2
# 1 "./ext_eeprom_interface.h" 1
# 23 "./ext_eeprom_interface.h"
    void ext_eeprom_init(uint32_t Fosc);
    uint8_t ext_eeprom_read(uint8_t addr);
    uint8_t ext_eeprom_write(uint8_t addr, uint8_t data);
    void ext_eeprom_write_bytes(uint8_t addr_beg, uint8_t len, const void *data);
    void ext_eeprom_read_bytes(uint8_t addr_beg, uint8_t len, void *data);
    void ext_eeprom_clear_bytes(uint8_t addr_beg, uint8_t len);
    void ext_eeprom_deinit(void);
# 22 "Main.c" 2
# 1 "./UART_Interface.h" 1
# 18 "./UART_Interface.h"
    void uart_init(uint32_t bauds, uint32_t Fosc);

    uint8_t getByte_uart(uint8_t *data);
    void putByte_uart(uint8_t data);

    void uart_isr(void);

    void writeBytes_uart(const uint8_t *data, uint8_t size);
    uint8_t readBytes_uart(uint8_t *data, uint8_t size);

    void uart_deinit(void);
# 23 "Main.c" 2
# 68 "Main.c"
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
static __attribute__((inline)) void displayEventCLCD(void);
static void displaySpeedCLCD(void);
static __attribute__((inline)) sm_blackbox_e updateBB(uint16_t opt);
static void scrub_ext_eeprom(void);
static __attribute__((inline)) void str_equate(char *dest, char *src);
static void fillLogLineCLCD(int idx, uint8_t line_num, bb_quantum_t quant);
static __attribute__((inline)) void clearLinesCLCD(void);
static __attribute__((inline)) void stringToTime(char *str, char *time);
static void serialTransferLogs(void);

static char line1[16U + 1U] = "  TIME - EV - SP" "\0";
static char line2[16U + 1U] = {0};

static int8_t bb_gear;
static uint8_t bb_speed;
static uint8_t change_flag;

static uint16_t ext_eeprom_used_space = 0U;
static uint8_t ext_eeprom_circled = 0U;

static void __attribute__((picinterrupt(("")))) globalISR(void) {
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

    while(rtc_init(20000000U, "13:56:29") != 0U);
    CLCD_init(0, 1, 1, 0, 0);
    keypad_keys_init((1 << 0) | (1 << 1) | (1 << 2) | (1 << 3) | (1 << 4) | (1 << 5));
    adc_init();
    ext_eeprom_init(20000000U);
    uart_init(9600U, 20000000U);
    writeBytes_uart((const uint8_t*)"Serial Link Established", 24U);
    putByte_uart((uint8_t)'\n');
    _delay((unsigned long)((500U)*(20000000U/4000.0)));

    if(ext_eeprom_read(0x00U) != 0xBCU) {
        ext_eeprom_write(0x00U, 0xBCU);
        ext_eeprom_write_bytes(0x01U, (uint8_t)sizeof(uint16_t), &ext_eeprom_used_space);
    }
    else {
        ext_eeprom_read_bytes(0x01U, (uint8_t)sizeof(uint16_t), (void*)&ext_eeprom_used_space);
    }





    while(1) {
        switch(state) {
            case DEFAULT_SCREEN: {
                rtc_time_t curr_ts = {0};
                curr_ts = rtc_gettime();
                timeToString(&curr_ts, line2);

                sm_blackbox_e ret = updateBB(scanKeys_keypad_block(0, 10U));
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

                    if((0x03U + (uint8_t)(ext_eeprom_used_space*bb_quant_len) + bb_quant_len) > 0xFFU) {
                        ext_eeprom_used_space = 0U;
                        ext_eeprom_circled = 1U;
                    }

                    ext_eeprom_write_bytes((0x03U + (uint8_t)(ext_eeprom_used_space*bb_quant_len)), bb_quant_len, (const void*)&curr_quant);
                    ext_eeprom_used_space++;
                    ext_eeprom_write_bytes(0x01U, (uint8_t)sizeof(uint16_t), &ext_eeprom_used_space);
                }

                break;
            }
            case LOGIN_SCREEN: {
                if((password & 0x0F) == (0x0A & 0x0F)) {
                    _delay((unsigned long)((500U)*(20000000U/4000.0)));
                    state = MENU_SCREEN;
                    clearLinesCLCD();
                    break;
                }
                if(login_try >= 4U) {
                    _delay((unsigned long)((500U)*(20000000U/4000.0)));
                    state = DEFAULT_SCREEN;
                    password = 0U;
                    clearLinesCLCD();
                    str_equate(line1, "  TIME - EV - SP" "\0");
                    break;
                }
                if(pass_iter >= 4U) {
                    _delay((unsigned long)((1000U)*(20000000U/4000.0)));
                    pass_iter = 0U;
                    login_try++;
                    password = 0U;
                    line2[0] = 0;
                    line1[0] = 0;
                    writeStringCLCD((const unsigned char*)"                ", (((1) == 0U) ? (0x80 + ((0)%16U)) : (((1) == 1U) ? (0xC0 + ((0)%16U)) : (((1) == 2U) ? (0x94 + ((0)%16U)) : (((1) == 3U) ? (0xD4 + ((0)%16U)) : 0x01U)))));
                    break;
                }

                str_equate(line1, "PASSWORD" "\0");

                uint16_t keys = scanKeys_keypad_block(0, 10U);
                if((keys & (1 << 0)) != 0U) {
                    line2[pass_iter] = '*';
                    password |= (1U << pass_iter);
                    line2[++pass_iter] = 0;
                }
                if((keys & (1 << 1)) != 0U) {
                    line2[pass_iter] = '*';
                    password &= ~(1U << pass_iter);
                    line2[++pass_iter] = 0;
                }
                if((keys & (1 << 2)) != 0U) {
                    _delay((unsigned long)((500U)*(20000000U/4000.0)));
                    state = DEFAULT_SCREEN;
                    password = 0U;
                    clearLinesCLCD();
                    str_equate(line1, "  TIME - EV - SP" "\0");
                }

                break;
            }
            case MENU_SCREEN: {
                static uint8_t menu_iter = 0U;
                static uint8_t menu_sel_iter = 0U;
                static char *menu_opts[4] = {"    VIEW LOG" "\0", "    SET TIME" "\0", "    CLEAN LOG" "\0", "    DOWNLOAD LOG" "\0"};

                uint16_t keys = scanKeys_keypad_block(0, 10U);
                if((keys & (1 << 0)) != 0U) {
                    menu_sel_iter++;
                    clearCLCD();
                }
                if((keys & (1 << 1)) != 0U) {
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
                if((keys & (1 << 2)) != 0U) {
                    state = DEFAULT_SCREEN;
                    clearLinesCLCD();
                    str_equate(line1, "  TIME - EV - SP" "\0");
                    str_equate(line2, "                ");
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
                    str_equate(line1, "    HH:MM:SS    " "\0");
                    str_equate(line2, "    X0:00:00    " "\0");
                    time_mod_iter2 = 4;
                    setTimeScreenFlag = 1U;
                }

                uint16_t keys = scanKeys_keypad_block(0, 10U);
                if((keys & (1 << 0)) != 0U) {
                    line2[time_mod_iter2]++;
                    if(line2[time_mod_iter2] > '9' || line2[time_mod_iter2] < '0') {
                        line2[time_mod_iter2] = '0';
                    }
                }
                if((keys & (1 << 1)) != 0U) {
                    time_mod_iter2++;
                    if(time_mod_iter2 > 11) {
                        time_mod_iter2 = 4;
                    }
                    if(line2[time_mod_iter2] == ':') {
                        time_mod_iter2++;
                    }
                    line2[time_mod_iter2] = 'X';
                }
                if((keys & (1 << 2)) != 0U) {
                    state = DEFAULT_SCREEN;
                    char time_mod[9];
                    stringToTime(line2, time_mod);
                    while(rtc_reinit(20000000U, time_mod) != 0U);
                    clearLinesCLCD();
                    str_equate(line1, "  TIME - EV - SP" "\0");
                }
                if((keys & (1 << 5)) != 0U) {
                    state = MENU_SCREEN;
                    clearLinesCLCD();
                }
                if((keys & (1 << 4)) != 0U) {
                    time_mod_iter2--;
                    if(time_mod_iter2 < 4) {
                        time_mod_iter2 = 11;
                    }
                    if(line2[time_mod_iter2] == ':') {
                        time_mod_iter2--;
                    }
                    line2[time_mod_iter2] = 'X';
                }
                if((keys & (1 << 3)) != 0U) {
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
                    str_equate(line1, "# TIME   EV  SP" "\0");
                    ext_eeprom_log_iter = 0U;
                    ext_eeprom_log_flag2 = 1U;
                }
                if(ext_eeprom_circled == 1U && ext_eeprom_log_flag == 0U) {
                    ext_eeprom_log_iter = (uint8_t)(ext_eeprom_used_space + 1U);
                    ext_eeprom_log_flag = 1U;
                }

                uint16_t keys = scanKeys_keypad_block(0, 10U);
                if((keys & (1 << 0)) != 0U) {
                    ext_eeprom_log_iter++;
                    clearCLCD();
                }
                if((keys & (1 << 1)) != 0U) {
                    if(ext_eeprom_log_iter == 0U && ext_eeprom_circled == 0U) {
                        ext_eeprom_log_iter = (uint8_t)(ext_eeprom_used_space - 1U);
                    }
                    else {
                        ext_eeprom_log_iter--;
                    }
                    clearCLCD();
                }
                if((keys & (1 << 2)) != 0U) {
                    clearLinesCLCD();
                    state = MENU_SCREEN;
                    break;
                }

                if((ext_eeprom_circled == 0U && ext_eeprom_log_iter >= ext_eeprom_used_space) || (ext_eeprom_circled == 1U)) {
                    ext_eeprom_log_iter = 0U;
                }
                if((keys & ((1 << 0) | (1 << 1))) != 0U) {
                    bb_quantum_t quantum1, quantum2;
                    ext_eeprom_read_bytes((0x03U + (uint8_t)(ext_eeprom_log_iter*bb_quant_len)), bb_quant_len, &quantum1);
                    ext_eeprom_read_bytes((0x03U + (uint8_t)((ext_eeprom_log_iter + 1U)*bb_quant_len)), bb_quant_len, &quantum2);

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
                writeStringCLCD((const unsigned char*)"Scrubbing", (((1) == 0U) ? (0x80 + ((0)%16U)) : (((1) == 1U) ? (0xC0 + ((0)%16U)) : (((1) == 2U) ? (0x94 + ((0)%16U)) : (((1) == 3U) ? (0xD4 + ((0)%16U)) : 0x01U)))));
                scrub_ext_eeprom();
                writeStringCLCD((const unsigned char*)"BlackBox Reset", (((1) == 0U) ? (0x80 + ((0)%16U)) : (((1) == 1U) ? (0xC0 + ((0)%16U)) : (((1) == 2U) ? (0x94 + ((0)%16U)) : (((1) == 3U) ? (0xD4 + ((0)%16U)) : 0x01U)))));
                _delay((unsigned long)((1000)*(20000000U/4000.0)));
                writeStringCLCD((const unsigned char*)"                ", (((1) == 0U) ? (0x80 + ((0)%16U)) : (((1) == 1U) ? (0xC0 + ((0)%16U)) : (((1) == 2U) ? (0x94 + ((0)%16U)) : (((1) == 3U) ? (0xD4 + ((0)%16U)) : 0x01U)))));

                line2[0] = 0;
                state = DEFAULT_SCREEN;
                ext_eeprom_used_space = 0U;

                str_equate(line1, "  TIME - EV - SP" "\0");
                ext_eeprom_write(0x00U, 0xBCU);
                ext_eeprom_write_bytes(0x01U, (uint8_t)sizeof(uint16_t), &ext_eeprom_used_space);
                break;
            }
            case BB_NC: {
                break;
            }
        }
        _delay((unsigned long)((50)*(20000000U/4000.0)));
        writeStringCLCD((const unsigned char*)line1, (((0) == 0U) ? (0x80 + ((0)%16U)) : (((0) == 1U) ? (0xC0 + ((0)%16U)) : (((0) == 2U) ? (0x94 + ((0)%16U)) : (((0) == 3U) ? (0xD4 + ((0)%16U)) : 0x01U)))));
        writeStringCLCD((const unsigned char*)line2, (((1) == 0U) ? (0x80 + ((0)%16U)) : (((1) == 1U) ? (0xC0 + ((0)%16U)) : (((1) == 2U) ? (0x94 + ((0)%16U)) : (((1) == 3U) ? (0xD4 + ((0)%16U)) : 0x01U)))));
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
        ext_eeprom_read_bytes((0x03U + (uint8_t)(idx*unit_len)), unit_len, &quantum1);
        fillLogLineCLCD((int)idx, 0, quantum1);
        writeBytes_uart((const uint8_t*)line1, (16U + 1U));
        putByte_uart((uint8_t)'\n');
    }

    return;
}

static __attribute__((inline)) void clearLinesCLCD(void) {
    clearCLCD();
    line1[0] = 0;
    line2[0] = 0;

    return;
}

static void fillLogLineCLCD(int idx, uint8_t line_num, bb_quantum_t quant) {
    char *line = (line_num == 1U) ? line2 : line1;
    int iter = 12 + 2;

    for(int x = 0; x < (16U + 1U); x++) {
        line[x] = ' ';
    }
    line[16U] = 0;

    line[iter++] = (char)(quant.speed/10U) + '0';
    line[iter++] = (char)(quant.speed%10U) + '0';

    iter = 9 + 2;
    switch(quant.gear) {
        case -2: {
            line[iter++] = 'C';
            break;
        }
        case 0: {
            line[iter++] = 'N';
            break;
        }
        case 1: {
            line[iter++] = '1';
            break;
        }
        case 2: {
            line[iter++] = '2';
            break;
        }
        case 3: {
            line[iter++] = '3';
            break;
        }
        case 4: {
            line[iter++] = '4';
            break;
        }
        case 5: {
            line[iter++] = '5';
            break;
        }
        case 6: {
            line[iter++] = '6';
            break;
        }
        case 7: {
            line[iter++] = 'R';
            break;
        }
        case 8: {
            line[iter++] = 'P';
            break;
        }
        default: {
            const char *tmp = "ON";
            line[iter++] = tmp[0];
            line[iter++] = tmp[1];
        }
    }
    line[iter] = ' ';

    iter = 2;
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

static __attribute__((inline)) void stringToTime(char *str, char* time) {
    for(int idx = 4; idx <= 11; idx++) {
        if(str[idx] == 'X') {
            time[idx - 4] = '0';
        }
        else {
            time[idx - 4] = str[idx];
        }
    }
    time[11 - 4 + 1] = 0;

    return;
}

static __attribute__((inline)) void str_equate(char *dest, char *src) {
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
    writeStringCLCD((const unsigned char*)"CLEAR COMPLETE", (((1) == 0U) ? (0x80 + ((0)%16U)) : (((1) == 1U) ? (0xC0 + ((0)%16U)) : (((1) == 2U) ? (0x94 + ((0)%16U)) : (((1) == 3U) ? (0xD4 + ((0)%16U)) : 0x01U)))));



}

static void displaySpeedCLCD(void) {
    int iter2 = 12;
    uint16_t pot = adc_read(0U);
    pot = (pot*99U)/1023U;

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

static __attribute__((inline)) sm_blackbox_e updateBB(uint16_t opt) {
    sm_blackbox_e val = BB_NC;
    if((opt & (1 << 0)) != 0U) {
        change_flag = 1U;
        bb_gear++;
        if(bb_gear > 8) {
            bb_gear = 0;
        }
    }
    if((opt & (1 << 1)) != 0U) {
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
    if((opt & (1 << 2)) != 0U) {
        change_flag = 1U;
        bb_gear = -2;
    }
    if((opt & (1 << 3)) != 0U) {
        val = LOGIN_SCREEN;
    }

    return val;
}

static __attribute__((inline)) void displayEventCLCD(void) {
    int iter2 = 9;
    switch(bb_gear) {
        case -2: {
            line2[iter2++] = 'C';
            break;
        }
        case 0: {
            line2[iter2++] = 'N';
            break;
        }
        case 1: {
            line2[iter2++] = '1';
            break;
        }
        case 2: {
            line2[iter2++] = '2';
            break;
        }
        case 3: {
            line2[iter2++] = '3';
            break;
        }
        case 4: {
            line2[iter2++] = '4';
            break;
        }
        case 5: {
            line2[iter2++] = '5';
            break;
        }
        case 6: {
            line2[iter2++] = '6';
            break;
        }
        case 7: {
            line2[iter2++] = 'R';
            break;
        }
        case 8: {
            line2[iter2++] = 'P';
            break;
        }
        default: {
            const char *tmp = "ON";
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

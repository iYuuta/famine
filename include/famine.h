#ifndef FAMINE 
#define FAMINE

#define _GNU_SOURCE

#include <elf.h>

#include <sys/mman.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <errno.h>
#include <fcntl.h>
#include <stdbool.h>
#include <time.h>

// GENERAL PURPOSE MACROS
#define PNAME              "famine"
#define woody_version      "0x1 <foundations.>"
#define TPNAME             "Famine"
#define value_params_size   0x3

// FILE SIGNATURES
#define ELF_MAGIC          "\x7f\x45\x4c\x46"
#define PE_MAGIC           "\x50\x45\x00\x00"
#define MACH_O_MAGIC       "\xfe\xed\xfa\xce"

// XTEA
#define XTEA_ROUNDS        0x40
#define XTEA_DELTA         0x9e3779b9

// KBYTES UNITS IN BYTES
#define _64KB              0x10000
#define _32KB              0x8000
#define _16KB              0x4000
#define _08KB              0x2000
#define _04KB              0x1000

// UNSINGED INTEGER TYPES MAX VALUES
#define U64_MAX            0xffffffffffffffff
#define U32_MAX            0xffffffff
#define U16_MAX            0xffff
#define U08_MAX            0xff

#define _likely_(x)        __builtin_expect(!!(x), 1)
#define _unlikely_(x)      __builtin_expect(!!(x), 0)

typedef enum {
	ELF,
	PE,
	MACH_O
} FT;

typedef enum {
	_32,
	_64
} ARCH;

#define DEFAULT_FT          ELF
#define DEFAULT_ARCH        _32

// ass_src/xtea_encipher_64.asm
extern void encipher64(uint32_t*, uint32_t*);

// ass_src/ft_unlink64.asm
extern void ft_unlink(uint8_t *);

// utils.c
size_t round_up_page_size(size_t);
size_t round_up_64(size_t);

// ENio.c
uint16_t rd16(uint8_t*, bool);
uint32_t rd32(uint8_t*, bool);
uint64_t rd64(uint8_t*, bool);

// string.c
void wmemzero(volatile uint8_t*, uint32_t); 
void wmemset(volatile void*, uint8_t, uint32_t);
void wmemsetw(volatile uint16_t*, uint16_t, uint32_t);
void wmemsetdw(volatile uint32_t*, uint32_t, uint32_t);
uint8_t wmemcmp(uint8_t*, uint8_t*, uint64_t);
uint8_t wstrcmp(uint8_t*, uint8_t*);
void wmemcpy(void*, void*, uint64_t);
void wstrcpy(uint8_t*, uint8_t*);
uint16_t wstrlen(uint8_t*);

// xtea.c
void encipher(uint32_t[], uint32_t[]);
void decipher(uint32_t[], uint32_t[]);

#endif

%ifndef FAMINE_INC
%define FAMINE_INC

%define _GNU_SOURCE

// GENERAL PURPOSE MACROS
%define value_params_size   0x3

// FILE SIGNATURES
%define ELF_MAGIC          "\x7f\x45\x4c\x46"
%define PE_MAGIC           "\x50\x45\x00\x00"
%define MACH_O_MAGIC       "\xfe\xed\xfa\xce"

// XTEA
%define XTEA_ROUNDS        0x40
%define XTEA_DELTA         0x9e3779b9

// KBYTES UNITS IN BYTES
%define _64KB              0x10000
%define _32KB              0x8000
%define _16KB              0x4000
%define _08KB              0x2000
%define _04KB              0x1000

// UNSINGED INTEGER TYPES MAX VALUES
%define U64_MAX            0xffffffffffffffff
%define U32_MAX            0xffffffff
%define U16_MAX            0xffff
%define U08_MAX            0xff

// src/xtea_encipher_64.asm
extern encipher64

// src/ft_unlink.asm
extern ft_unlink

%endif

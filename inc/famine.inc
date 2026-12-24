%ifndef FAMINE_INC
%define FAMINE_INC

; ============================================================
; SYSCALLS 
; ============================================================
%define SYS_write           1
%define SYS_open            2
%define SYS_close           3
%define SYS_fstat           5
%define SYS_lseek           8
%define SYS_mmap            9
%define SYS_munmap          11
%define SYS_msync           26
%define SYS_exit            60
%define SYS_ftruncate       77
%define SYS_getdents64      217

; ============================================================
; OPEN FLAGS
; ============================================================
%define O_RDONLY            0
%define O_RDWR              2
%define O_DIRECTORY         0x10000      ; required for opening dirs

; ============================================================
; MMAP FLAGS
; ============================================================
%define PROT_R              1            ; inspection phase (read-only map)
%define PROT_RW             3            ; write phase (R|W)
%define MAP_SHARED          1            ; changes hit disk
%define MAP_PRIVATE         2            ; changes stay local (inspection)
%define MS_SYNC             4

; ============================================================
; DIRENT TYPES 
; ============================================================
%define DT_UNKNOWN          0
%define DT_DIR              4            ; regular file
%define DT_REG              8            ; directory
%define DT_LNK              10           ; symbolic link


; ============================================================
; ELF64 important offsets
; ============================================================
; to be added

; ============================================================
; PROGRAM HEADER field offsets 
; ============================================================
; to be added

; ============================================================
; CUSTOM SIZES
; ============================================================
%define DIRBUF_SIZE         4096
%define PATHBUF_SIZE        4096
%define PAGE_SIZE           0x1000       ; for (p_vaddr - p_offset) % p_align == 0
%define PAGE_MASK           0xFFF
%define RESV_stack   0x400 ; 1024
%define FILEPATHSIZE_OFF    8
%define CWDPATHSIZE_OFF     16
%define PARASITE_VADDR_OFF  24
%define ORIGINAL_ENTRY_OFF  32
%define FILEPATH_OFF        (32 + 0x1000)
%define CWDPATH_OFF         (4128 + 0x1000)
%define STRUCT_SIZE         (8224)

; ============================================================
; IMPORTANT NUMBERS 
; ============================================================
%define _64KB              0x10000
%define _32KB              0x8000
%define _16KB              0x4000
%define _08KB              0x2000
%define _04KB              0x1000

%define U64_MAX            0xffffffffffffffff
%define U32_MAX            0xffffffff
%define U16_MAX            0xffff
%define U08_MAX            0xff

; ============================================================
;  FILE SIGNATURES
; ============================================================
%define ELF_MAGIC          "\x7f\x45\x4c\x46"
%define PE_MAGIC           "\x50\x45\x00\x00"
%define MACH_O_MAGIC       "\xfe\xed\xfa\xce"

; ============================================================
; XTEA 
; ============================================================
%define XTEA_ROUNDS        0x40
%define XTEA_DELTA         0x9e3779b9

; src/xtea_encipher_64.asm
extern encipher64

; src/ft_unlink.asm
extern ft_unlink

; src/ft_strcmp.asm
extern ft_strcmp 

; src/ft_strlen.asm
extern ft_strlen

; src/ft_memcpy.asm
extern ft_memcpy

; src/ft_memset.asm
extern ft_memset

%endif

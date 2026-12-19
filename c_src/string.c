#include <famine.h>

void fmemzero(volatile uint8_t *buff, uint32_t size) {
        for (uint32_t i = 0; i < size; i++)
		buff[i] = 0;
}

void fmemset(volatile void *b, uint8_t ch, uint32_t size) {
	volatile uint8_t *buff = (uint8_t*)b;
	for (uint32_t i=0; i < size; i++)
		buff[i] = ch;
}

void fmemsetw(volatile uint16_t *buff, uint16_t wd, uint32_t size) {
	for (uint32_t i=0; i< size; i++)
		buff[i] = wd;
}

void fmemsetdw(volatile uint32_t *buff, uint32_t dwd, uint32_t size) {
	for (uint32_t i=0; i < size; i++)
		buff[i] = dwd;
}

void fmemsetqw(volatile uint64_t *buff, uint64_t qwd, uint32_t size) {
	for (uint32_t i=0; i < size; i++)
		buff[i] = qwd;
}

uint8_t fstrcmp(uint8_t *str1, uint8_t *str2) {
        for (; *str1 != 0 && *str2 != 0 && *str1 == *str2; str1++, str2++);
        return *str1 - *str2;
}

uint8_t fmemcmp(uint8_t *str1, uint8_t *str2, uint64_t s) {
        for (; s && *str1 != 0 && *str2 != 0 && *str1 == *str2; s--, str1++, str2++);
        return *str1 - *str2;
}

void fmemcpy(void *p1, void *p2, uint64_t s) {
	uint8_t *m1 = (uint8_t*)p1;
	uint8_t *m2 = (uint8_t*)p2;
	for (; s; s--, m1++, m2++)
		*m1 = *m2;
}

void fstrcpy(uint8_t *m1, uint8_t *m2) {
	for (; *m1 != 0 && *m2 != 0; m1++, m2++)
		*m1 = *m2;
}

uint16_t fstrlen(uint8_t *str) {
        uint16_t len = 0;
        for (; *str != 0; str++)
	      len++;
        return len;
}

#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    unsigned long addr = strtoul(argv[1], NULL, 16);

    FILE *f = fopen("/sys/kernel/debug/ec/ec0/io", "rb");
    if (!f) return 1;
    fseek(f, addr, SEEK_SET);
    printf("%d\n", fgetc(f));
    fclose(f);
    return 0;
}
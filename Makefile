NAME      = Famine 
INC       = -Iinc/
AS        = nasm
LD        = ld
ASFLAGS   = -f elf64 $(INC)
LDFLAGS   = -m elf_x86_64

SRCS          = $(wildcard src/*.asm)
HEADERS       = $(wildcard inc/*.inc)
OBJS          = $(patsubst src/%.asm, build/%.o, $(SRCS))

all: $(NAME)

$(NAME): $(OBJS) 
	$(LD) $(LDFLAGS) -o $@ $^ 

build/%.o: src/%.asm $(HEADERS)
	@mkdir -p $(dir $@)
	$(AS) $(ASFLAGS) $< -o $@ 

clean:
	rm -rf build

fclean: clean
	rm -rf $(NAME)

re: fclean all

.PHONY: all clean fclean re

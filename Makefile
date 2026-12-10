PROJECT := Legado_de_Santarem
VERSION := V1.5

ARCH := -mthumb -mthumb-interwork
CFLAGS := $(ARCH) -Wall -O2
LDFLAGS := $(ARCH) -Wl,--gc-sections

OFILES := src/main.o

ifeq ($(strip $(DEVKITARM)),)
$(error DEVKITARM não está definido!)
endif

include $(DEVKITARM)/gba_rules

all: $(PROJECT)_$(VERSION).gba

$(PROJECT)_$(VERSION).gba: $(PROJECT).elf
	$(OBJCOPY) -O binary $< $@
	$(GBAFIX) $@ -t"SANTAREM" -cBSAS

$(PROJECT).elf: $(OFILES)
	$(CC) $(LDFLAGS) $(OFILES) -o $@ -lgba

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OFILES) $(PROJECT).elf $(PROJECT)_$(VERSION).gba

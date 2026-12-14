ASM = nasm
QEMU = qemu-system-x86_64
GDB = gdb

INC = -Isrc/

SRC_BOOT = src/boot.s
SRC_STAGE2 = src/main.s src/write_utils.s src/keyboard.s

BUILD = build
BOOT_BIN = $(BUILD)/boot.bin
STAGE2_BIN = $(BUILD)/main.bin
IMG = $(BUILD)/disco.img

.PHONY: all run debug clean

all: $(IMG)

$(BUILD):
	mkdir -p $(BUILD)

$(STAGE2_BIN): $(SRC_STAGE2) | $(BUILD)
	$(ASM) -f bin $(INC) src/main.s -o $(STAGE2_BIN)
	truncate -s $$(( ($$(stat -c%s $(STAGE2_BIN)) + 511) / 512 * 512 )) $(STAGE2_BIN)

$(BOOT_BIN): $(SRC_BOOT) $(STAGE2_BIN) | $(BUILD)
	$(ASM) -f bin $(INC) -DSECONDO_STADIO=$$(( $$(stat -c%s $(STAGE2_BIN)) / 512 )) $(SRC_BOOT) -o $(BOOT_BIN)

$(IMG): $(BOOT_BIN) $(STAGE2_BIN)
	cat $(BOOT_BIN) $(STAGE2_BIN) > $(IMG)

run: $(IMG)
	$(QEMU) -drive format=raw,file=$(IMG)

debug: $(IMG)
	$(QEMU) -s -S -drive format=raw,file=$(IMG) &
	$(GDB) -ex "set architecture i8086" \
	       -ex "target remote localhost:1234" \
	       -ex "break *0x7c00" \
	       -ex "continue"

clean:
	rm -rf $(BUILD)
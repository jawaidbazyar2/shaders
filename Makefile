# HLSL → SPIR-V (glslang) → MSL (shadercross). No DXC required.

SHADERCROSS  := bin/shadercross
GLSLANG      := glslangValidator
BUILD_DIR    := build
INSTALL_DIR  := $(HOME)/src/gssquared/assets/shaders

SHADER_SRC   := crt.frag.hlsl
SHADER_SPV   := $(BUILD_DIR)/crt.frag.spv
SHADER_OUT   := crt.frag.metal
SHADER_HLSL  := $(wildcard *.hlsl)
SHADER_METAL := $(wildcard *.metal)

.PHONY: all clean shadercross deploy

all: $(SHADER_OUT) deploy

$(SHADERCROSS):
	./build-shadercross.sh

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(SHADER_SPV): $(SHADER_SRC) | $(BUILD_DIR)
	$(GLSLANG) -V -D -e main -S frag $< -o $@

$(SHADER_OUT): $(SHADER_SPV) $(SHADERCROSS)
	$(SHADERCROSS) $< -s SPIRV -d MSL -t fragment -e main -o $@

deploy: $(SHADER_OUT) $(SHADER_HLSL)
	mkdir -p $(INSTALL_DIR)
	cp $(SHADER_HLSL) $(SHADER_METAL) $(INSTALL_DIR)/

clean:
	rm -rf $(BUILD_DIR) $(SHADER_OUT)

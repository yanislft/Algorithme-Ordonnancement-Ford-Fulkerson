# Makefile — TP Ordonnancement de tâches (C++)

# === Config ===
CXX      := g++
CXXFLAGS := -std=c++17 -O2 -Wall -Wextra -pedantic
INCLUDES := -Isrc
SRC_DIR  := src
BUILD_DIR:= build
TARGET   := $(BUILD_DIR)/ordonnancement

SOURCES  := $(SRC_DIR)/main.cpp $(SRC_DIR)/utilities.cpp
HEADERS  := $(SRC_DIR)/utilities.h

# === Règles ===
$(TARGET): $(SOURCES) $(HEADERS) | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) $(INCLUDES) $(SOURCES) -o $(TARGET)

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

.PHONY: all run clean format

all: $(TARGET)

run: all
	$(TARGET)

clean:
	rm -rf $(BUILD_DIR)

# Optionnel : formatage (si clang-format est installé)
format:
	@command -v clang-format >/dev/null 2>&1 && clang-format -i $(SOURCES) $(HEADERS) || echo 'clang-format non installé'

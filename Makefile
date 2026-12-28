export THEOS ?= $(HOME)/theos

ARCHS = arm64
TARGET = iphone:clang:latest:15.0

DEBUG = 0
FINALPACKAGE = 1
FOR_RELEASE = 1
THEOS_PACKAGE_SCHEME = rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = HMOOD

HMOOD_FRAMEWORKS  = UIKit Foundation Metal MetalKit QuartzCore CoreGraphics Security
HMOOD_CCFLAGS     = -w -std=gnu++20 -fno-rtti -fno-exceptions -DNDEBUG -Wno-module-import-in-extern-c -Wno-deprecated-declarations -Wno-unused-variable -Wno-unused-value -Wno-unknown-pragmas
HMOOD_CFLAGS      = -w -fobjc-arc -Wno-deprecated-declarations -I./DARK -I./DARK/ESP -I./DARK/ESP/imgui
HMOOD_CXXFLAGS    = -w -std=gnu++20 -fno-rtti -fno-exceptions -DNDEBUG -I./DARK -I./DARK/ESP -I./DARK/ESP/imgui
HMOOD_LDFLAGS     = -Wl,-dead_strip

HMOOD_FILES = HMOOD/Engine.mm \
              HMOOD/Esp.mm \
              HMOOD/Menu.mm \
              $(wildcard DARK/ESP/*.mm) \
              $(wildcard DARK/ESP/*.m) \
              $(wildcard DARK/ESP/*.cpp) \
              $(wildcard DARK/ESP/imgui/*.mm) \
              $(wildcard DARK/ESP/imgui/*.cpp) \
              $(wildcard DARK/SDK/*.cpp)

include $(THEOS_MAKE_PATH)/tweak.mk

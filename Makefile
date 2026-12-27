#---------------------------------------------------------------------------------
.SUFFIXES:
#---------------------------------------------------------------------------------

ifeq ($(strip $(DEVKITARM)),)
$(error "Please set DEVKITARM in your environment. export DEVKITARM=<path to>devkitARM")
endif

TOPDIR ?= $(CURDIR)
include $(DEVKITARM)/3ds_rules

#---------------------------------------------------------------------------------
TARGET		:=	CosechaInfinita
BUILD		:=	build
SOURCES		:=	source
INCLUDES	:=	source

APP_TITLE	:=	Cosecha Infinita
APP_DESCRIPTION	:=	Hacienda Biscucuy — 10 Mundos y 40 Niveles en 3D
APP_AUTHOR	:=	Hacienda Biscucuy (Portuguesa, VE)
ICON		:=	$(TOPDIR)/assets/icon.png

LIBDIRS		:=	$(CTRULIB)
LIBPATHS	:=	$(foreach dir,$(LIBDIRS),-L$(dir)/lib)
INCLUDE		:=	$(foreach dir,$(LIBDIRS),-I$(dir)/include)

ARCH		:=	-march=armv6k -mtune=mpcore -mfloat-abi=hard -mtp=soft
CFLAGS		:=	-g -Wall -O2 -mword-relocations -ffunction-sections $(ARCH) $(INCLUDE) -D__3DS__
CFLAGS		+=	$(foreach dir,$(INCLUDES),-I$(TOPDIR)/$(dir))
LDFLAGS		:=	-specs=3dsx.specs -g $(ARCH) -Wl,-Map,$(notdir $*.map)
LIBS		:=	-lcitro2d -lcitro3d -lctru -lm

CFILES		:=	$(foreach dir,$(SOURCES),$(notdir $(wildcard $(dir)/*.c)))
OFILES		:=	$(CFILES:.c=.o)

OUTPUT		:=	$(CURDIR)/$(TARGET)

.PHONY: all clean

all: $(BUILD)
	@$(MAKE) --no-print-directory -C $(BUILD) -f $(CURDIR)/Makefile

$(BUILD):
	@mkdir -p $@

ifneq ($(BUILD),$(notdir $(CURDIR)))

export VPATH	:=	$(foreach dir,$(SOURCES),$(CURDIR)/$(dir))
export DEPSDIR	:=	$(CURDIR)/$(BUILD)

export TOPDIR
export OUTPUT
export TARGET
export APP_TITLE
export APP_DESCRIPTION
export APP_AUTHOR
export ICON
export OFILES
export LDFLAGS
export LIBS
export LIBPATHS
export INCLUDE

all: $(OUTPUT).3dsx $(OUTPUT).smdh

$(OUTPUT).3dsx: $(OUTPUT).elf $(OUTPUT).smdh

$(OUTPUT).elf: $(OFILES)

%.o: %.c
	$(CC) -MMD -MP -MF $(DEPSDIR)/$*.d $(CFLAGS) -c $< -o $@

else

DEPENDS := $(OFILES:.o=.d)

$(OUTPUT).elf: $(OFILES)
	$(CC) $(LDFLAGS) $(OFILES) $(LIBPATHS) $(LIBS) -o $@

-include $(DEPENDS)

endif

clean:
	@rm -fr $(BUILD) $(TARGET).3dsx $(TARGET).smdh $(TARGET).elf

#
# GNUmakefile - The path GNUSTEP_MAKEFILES must be set
#
ifeq ($(GNUSTEP_MAKEFILES),)
 GNUSTEP_MAKEFILES := $(shell gnustep-config --variable=GNUSTEP_MAKEFILES 2>/dev/null)
  ifeq ($(GNUSTEP_MAKEFILES),)
    $(warning )
    $(warning Unable to obtain GNUSTEP_MAKEFILES setting from gnustep-config!)
    $(warning Perhaps gnustep-make is not properly installed,)
    $(warning so gnustep-config is not in your PATH.)
    $(warning )
    $(warning Your PATH is currently $(PATH))
    $(warning )
  endif
endif
ifeq ($(GNUSTEP_MAKEFILES),)
 $(error You need to set GNUSTEP_MAKEFILES before compiling!)
endif

include $(GNUSTEP_MAKEFILES)/common.make

# Specify the application name
VERSION = 0.1.0
APP_NAME = Memory
$(APP_NAME)_APPLICATION_ICON = Memory.tiff

#
# Resource files
#
$(APP_NAME)_RESOURCE_FILES = \
Resources/Memory.tiff

#
# Header files
#
$(APP_NAME)_HEADER_FILES = \
Memory.h

# Source files
$(APP_NAME)_OBJC_FILES = main.m Memory.m

include $(GNUSTEP_MAKEFILES)/application.make


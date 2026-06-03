PROJNAME = iup
LIBNAME  = iupgl
OPT = YES

ifdef DBG
  DEFINES += IUP_ASSERT
endif  

INCLUDES = ../include ../src
ifdef USE_PKGCONFIG
  FULL_INCLUDES+=-I/opt/homebrew/include
  FULL_INCLUDES+=$(shell pkg-config --cflags-only-I x11 xcb)
  FULL_LDIR+=-L/opt/homebrew/lib
endif

LDIR = ../lib/$(TEC_UNAME)  
LIBS = iup

USE_OPENGL = YES
SRC = iup_glcanvas.c

ifneq ($(findstring Win, $(TEC_SYSNAME)), )
  SRC += iup_glcanvas_win.c
else ifneq ($(findstring Haiku, $(TEC_SYSNAME)), )
  SRC += iup_glcanvas_haiku.c
else
  SRC += iup_glcanvas_x.c
  USE_X11 = Yes
endif

ifneq ($(findstring MacOS, $(TEC_UNAME)), )
  ifneq ($(TEC_SYSMINOR), 4)
    BUILD_DYLIB=Yes
  endif
endif

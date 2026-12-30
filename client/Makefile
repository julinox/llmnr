#####################################################################
# This will only work in GNU GCC or a C compiler who supports       #
# the -MD -MP flags provided by GCC                                 #
#####################################################################

#####################################################################
# Variables                                                         #
#####################################################################

CC := gcc
LIB := libnss_llmnr.so.2.1
SONAME := libnss_llmnr.so.2

LIBFLAG := -shared -o
LFLAGS := -g -Wall -Wextra -o
CFLAGS := -fPIC -c -g -Wall -Wextra
.DEFAULT_GOAL := release

#####################################################################
# Dependency generation variables                                   #
# MMD to generate the dependency file                               #
# MT to set the name of the target                                  #
# MP generates dummy rules for all the prerequisites. This will     #
# prevent make from generate errors from missing prerequistes files #
# MF to indicate where to put the output file                       #
#####################################################################

DEPENDENCYDIR := .d
DEPENDENCYFLAGS = -MMD -MT $@ -MP -MF $(DEPENDENCYDIR)/$*.d
POSTCOMPILE = mv -f $(DEPENDENCYDIR)/$*.td $(DEPENDENCYDIR)/$*.d

#####################################################################
# Variables related to source, header and object files              #
# SRCEXTRA will contain source files that don't have a              #
# header file                                                       #
#####################################################################

SRC := nss_llmnr_s1.c nss_llmnr_s2.c nss_llmnr_s3.c\
       nss_llmnr_cache.c nss_llmnr_netinterface.c \
       nss_llmnr_responses.c nss_llmnr_answers.c \
       nss_llmnr_strlist.c nss_llmnr_utils.c \
       nss_llmnr_print.c nss_llmnr_packet.c \
       nss_llmnr_cacheclean.c

SRCEXXTRA := nss_llmnr.c
INCLUDE := nss_llmnr_defs.h $(SRC:.c=.h)
OBJS := $(SRC:.c=.o) $(SRCEXXTRA:.c=.o)

#####################################################################
# Paths for source and includes directorys                          #
#####################################################################

SRCPATH := src
INCPATH := include
vpath %.c $(SRCPATH)
vpath %.h $(INCPATH)
vpath %.d $(DEPENDENCYDIR)

#####################################################################
# Rules                                                             #
#####################################################################

$(shell mkdir -p $(DEPENDENCYDIR) >/dev/null)

$(LIB): $(OBJS) $(CACHEC)
	$(CC) $(LIBFLAG) $(LIB) -Wl,-soname,$(SONAME) $(OBJS)

%.o: %.c
	$(CC) $(DEPENDENCYFLAGS) $(CFLAGS) $<

%.d: ;
-include $(patsubst %,$(DEPENDENCYDIR)/%.d,$(basename $(SRC)))

#####################################################################
# Phony rules                                                       #
#####################################################################

.PHONY: release build clean

release: $(LIB)
	@rm -f $(OBJS)
	@rm -rf $(DEPENDENCYDIR)

build: $(LIB)

clean:
	@rm -f $(OBJS) $(LIB)
	@rm -rf $(DEPENDENCYDIR)

#####################################################################
# This will only work in GNU GCC or a C compiler who supports       #
# the -MD -MP flags provided by GCC                                 #
#####################################################################

#####################################################################
# Compilation related variables                                     #
#####################################################################

CC := gcc
EXEC := llmnrd
CFLAGS := -g -c -Wall -Wextra
LFLAGS := -static -pthread -Wall -Wextra -o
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

SRC := llmnr_net_interface.c llmnr_names.c \
       llmnr_responder_s1.c llmnr_responder_s2.c \
       llmnr_syslog.c llmnr_rr.c llmnr_packet.c \
       llmnr_conflict.c llmnr_sockets.c llmnr_conflict_list.c \
       llmnr_print.c llmnr_signals.c llmnr_utils.c llmnr_str_list.c \

SRCEXXTRA := llmnr_responder.c
INCLUDE := llmnr_defs.h $(SRC:.c=.h)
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

$(EXEC): $(OBJS)
	$(CC) $(LFLAGS) $(EXEC) $(OBJS)

%.o: %.c
	$(CC) $(DEPENDENCYFLAGS) $(CFLAGS) $<

%.d: ;

-include $(patsubst %,$(DEPENDENCYDIR)/%.d,$(basename $(SRC)))

#####################################################################
# Phony rules                                                       #
#####################################################################

.PHONY: release build clean

release: $(EXEC)
	@rm -f $(OBJS)
	@rm -rf $(DEPENDENCYDIR)

build: $(EXEC)

clean:
	@rm -f $(OBJS) $(EXEC)
	@rm -rf $(DEPENDENCYDIR)

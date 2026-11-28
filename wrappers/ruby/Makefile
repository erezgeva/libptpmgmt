# SPDX-License-Identifier: GPL-3.0-or-later
# SPDX-FileCopyrightText: Copyright © 2022 Erez Geva <ErezGeva2@gmail.com>
#
# Makefile for Ruby libptpmgmt wrapper
#
# @author Erez Geva <ErezGeva2@@gmail.com>
# @copyright © 2022 Erez Geva
#
###############################################################################

RUBY_D:=wrappers/ruby
RUBY_NAME:=$(RUBY_D)/$(SWIG_NAME).cpp
RUBY_LNAME:=$(RUBY_D)/$(SWIG_LNAME)
ruby_SFLAGS:=-ruby
$(RUBY_LNAME).so_LDLIBS:=$(RUBY_LIB_FLAGS)
$(RUBY_LNAME).o: $(RUBY_NAME) $(HEADERS)
	$Q$(call LLC,$(CXXFLAGS_RUBY) -I$(RUBY_D) $(RUBY_INC_FLAGS))
$(RUBY_LNAME).so: $(RUBY_LNAME).o $(LIB_NAME_SO)
	$(SWIG_LD)
SWIG_ALL+=$(RUBY_LNAME).so
ifndef SKIP_CLKMGR
RUBY_CLKMGR:=$(RUBY_D)/$(CLKMGR_NAME)
RUBY_CLKMGR_SO:=$(RUBY_D)/$(CLKMGR_NAME).so
$(RUBY_CLKMGR_SO)_LDLIBS:=$(RUBY_LIB_FLAGS)
$(RUBY_CLKMGR).o: $(RUBY_CLKMGR).cpp
	$Q$(call LLC,$(CXXFLAGS_RUBY) -I$(RUBY_D) $(RUBY_INC_FLAGS) $(CLKMGR_CXXFLAGS))
$(RUBY_CLKMGR_SO): $(RUBY_CLKMGR).o $(CLKMGR_LIB_SO)
	$(SWIG_LD)
SWIG_ALL+=$(RUBY_CLKMGR_SO)
endif # SKIP_CLKMGR
RUBY_UTEST:=$(RUBY_D)/utest_help
RUBY_UTEST_SO:=$(RUBY_D)/utest_help.so
$(RUBY_UTEST_SO)_LDLIBS:=$(RUBY_LIB_FLAGS)
$(RUBY_UTEST).o: $(RUBY_UTEST).cpp
	$Q$(call LLC,$(CXXFLAGS_RUBY) -Iutest $(RUBY_INC_FLAGS))
$(RUBY_UTEST_SO): $(RUBY_UTEST).o $(LIBUTEST)
	$(SWIG_LD)
utest_ruby: $(LIB_NAME_SO) $(RUBY_LNAME).so $(RUBY_UTEST_SO)
	$(call Q_UTEST,Ruby)LD_PRELOAD=$(ASAN_PRE)./$< RUBYLIB=$(RUBY_D)\
	  $(RUBY_D)/utest.rb $(RUBY_NO_COL) $(RUBY_FILTERS)
	LD_PRELOAD=$(ASAN_PRE)./$< RUBYLIB=$(RUBY_D)\
	  $(RUBY_D)/utestSig.rb $(RUBY_NO_COL) $(RUBY_FILTERS)

install_ruby:
	$Q$(INSTALL_LIB) -D $(RUBY_LNAME).so -t $(DESTDIR)$(RUBY_SITE)
ifndef SKIP_CLKMGR
	$(INSTALL_LIB) -D $(RUBY_CLKMGR_SO) -t $(DESTDIR)$(RUBY_SITE)
endif # SKIP_CLKMGR

uninstall_ruby:
	$Q$(RM) $(DESTDIR)$(RUBY_SITE)/$(SWIG_LNAME).so\
	  $(DESTDIR)$(RUBY_SITE)/$(CLKMGR_NAME).so

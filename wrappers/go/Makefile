# SPDX-License-Identifier: GPL-3.0-or-later
# SPDX-FileCopyrightText: Copyright © 2023 Erez Geva <ErezGeva2@gmail.com>
#
# Makefile for go libptpmgmt wrapper
#
# @author Erez Geva <ErezGeva2@@gmail.com>
# @copyright © 2023 Erez Geva
#
###############################################################################

GO_D:=wrappers/go
# For debugging: print go-build commands
#GO_VERBOSE:=-x
# Go environment
CGO_CXXFLAGS!=$(GO_BIN) env CGO_CXXFLAGS
CGO_CXXFLAGS+=$(CXXFLAGS_GO) -I$(PWD)/$(SRC) -I$(PWD)/$(PUB)
CGO_CXXFLAGS+=-I$(PWD)/$(GO_D)
CGO_LDFLAGS!=$(GO_BIN) env CGO_LDFLAGS
CGO_LDFLAGS+=$(LDFLAGS) -lm
# GNU LD linker '-z notext'
# Don't report an error if the position-independent or shared object
# has dynamic relocations in read-only sections.
ifdef GO_USE_LD_NOTEXT
CGO_LDFLAGS+= -Wl,-z,notext
endif
ifndef SKIP_CLKMGR
CGO_CXXFLAGS+=-I$(PWD)/$(CLKMGR_DIR)
export GOPROXY=direct
ifdef GITHUB_ACTIONS
export GOMODCACHE=/tmp/go/pkg/mod
endif
endif #SKIP_CLKMGR
GOFLAGS!=$(GO_BIN) env GOFLAGS
GOFLAGS+=-buildvcs=false
export GOFLAGS CGO_CXXFLAGS
export GO111MODULE=on
ifdef GOARCH
# Cross compilation
export CXX CC GOARCH
export CGO_ENABLED=1
endif
go_SFLAGS+=-go

GO_SRC:=$(GO_D)/$(SWIG_LNAME)/$(SWIG_NAME).cpp
$(GO_SRC): $(GO_D)/$(SWIG_NAME).cpp | $(LIB_NAME_LA)
	$Q$(MKDIR_P) "$(@D)"
	cp $^ $(GO_D)/$(SWIG_LNAME).go $(GO_D)/$(SWIG_NAME).h $(@D)
$(GO_D)/$(SWIG_LNAME)/go.mod:
	$(Q_GEN)if [ -f $@ ];then $(TOUCH) $@;else $(MKDIR_P) "$(@D)"&&\
	cd $(@D)&&$(GO_BIN) mod init $(SWIG_LNAME) $(Q_ERR);fi
$(foreach n,gtest unit_test phc_ctl,$(GO_D)/$n/go.mod):\
	  $(GO_D)/$(SWIG_LNAME)/go.mod $(GO_SRC)
	$(Q_GEN)cd $(@D)&&if [ -f $(@F) ];then $(TOUCH) $(@F)\
	;else $(GO_BIN) mod init $(subst $(GO_D)/,,$(@D)) $(Q_ERR)&&\
	$(GO_BIN) mod edit -replace $(SWIG_LNAME)=../$(SWIG_LNAME);fi&&\
	$(GO_BIN) mod tidy $(Q_ERR)
$(GO_D)/gtest/gtest: export CGO_LDFLAGS+=$(PWD)/$(LIB_NAME_SO)
$(GO_D)/gtest/gtest: $(GO_D)/gtest/go.mod $(GO_D)/gtest/gtest.go $(GO_SRC)
	$(Q_LD)cd $(@D)&&$(GO_BIN) build $(GO_VERBOSE) .
$(GO_D)/phc_ctl/phc_ctl: export CGO_LDFLAGS+=$(PWD)/$(LIB_NAME_SO)
$(GO_D)/phc_ctl/phc_ctl: $(GO_D)/phc_ctl/go.mod $(GO_D)/phc_ctl/phc_ctl.go $(GO_SRC)
	$(Q_LD)cd $(@D) && $(GO_BIN) build $(GO_VERBOSE) .
SWIG_ALL+=$(GO_D)/gtest/gtest $(GO_D)/phc_ctl/phc_ctl
ifndef SKIP_CLKMGR
GO_CLKMGR_DIR:=$(GO_D)/$(CLKMGR_NAME)
GO_CLKMGR_SRC:=$(GO_CLKMGR_DIR)/$(CLKMGR_NAME).cpp
GO_CLKMGR_GTEST:=$(GO_D)/clkmgr_gtest
$(GO_CLKMGR_SRC): $(GO_D)/$(CLKMGR_NAME).cpp | $(CLKMGR_LIB_LA)
	$Q$(MKDIR_P) "$(@D)"
	cp $^ $(GO_D)/$(CLKMGR_NAME).go $(@D)
$(GO_CLKMGR_DIR)/go.mod:
	$(Q_GEN)if [ -f $@ ];then $(TOUCH) $@;else $(MKDIR_P) "$(@D)"&&\
	cd $(@D)&&$(GO_BIN) mod init $(CLKMGR_NAME) $(Q_ERR);fi
$(GO_CLKMGR_GTEST)/go.mod: $(GO_CLKMGR_DIR)/go.mod $(GO_CLKMGR_SRC)
	$(Q_GEN)cd $(@D)&&if [ -f $(@F) ];then $(TOUCH) $(@F)\
	;else $(GO_BIN) mod init $(subst $(GO_D)/,,$(@D)) $(Q_ERR)&&\
	$(GO_BIN) mod edit -replace $(CLKMGR_NAME)=../$(CLKMGR_NAME);fi&&\
	$(GO_BIN) mod tidy $(Q_ERR)
$(GO_CLKMGR_GTEST)/go.sum: $(GO_CLKMGR_GTEST)/go.mod
	$(Q_GEN)cd $(@D)&&if [ -f $(@F) ];then $(TOUCH) $(@F)\
	;else $(GO_BIN) get github.com/pborman/getopt/v2;fi
SWIG_ALL+=$(GO_CLKMGR_SRC) $(GO_CLKMGR_DIR)/go.mod
$(GO_CLKMGR_GTEST)/clkmgr_gtest: export CGO_LDFLAGS+=$(PWD)/$(CLKMGR_LIB_SO)
$(GO_CLKMGR_GTEST)/clkmgr_gtest: $(GO_CLKMGR_GTEST)/go.sum\
	  $(GO_CLKMGR_GTEST)/clkmgr_gtest.go
	$(Q_LD)cd $(@D)&&$(GO_BIN) build $(GO_VERBOSE) .
SWIG_ALL+=$(GO_CLKMGR_GTEST)/clkmgr_gtest
endif # SKIP_CLKMGR

$(GO_D)/utest_help/go.mod:
	$(Q_GEN)if [ -f $@ ];then $(TOUCH) $@;else $(MKDIR_P) "$(@D)"&&\
	cd $(@D)&&$(GO_BIN) mod init utest_help $(Q_ERR);fi&&\
	$(GO_BIN) mod tidy $(Q_ERR)
GO_UTEST_SRC:=$(GO_D)/utest_help/utest_help.cpp
$(GO_UTEST_SRC): $(GO_D)/utest_help.cpp | $(GO_D)/utest_help/go.mod $(LIBUTEST)
	$Q$(MKDIR_P) "$(@D)"
	cp $^ $@
	cp $(GO_D)/utest_help.go $(@D)
$(GO_D)/sig_unit_test/go.mod: $(GO_D)/$(SWIG_LNAME)/go.mod $(GO_SRC) \
	  $(GO_D)/utest_help/go.mod $(GO_UTEST_SRC)
	$(Q_GEN)cd $(@D)&&if [ -f $(@F) ];then $(TOUCH) $(@F)\
	;else $(GO_BIN) mod init sig_unit_test $(Q_ERR)&&\
	$(GO_BIN) mod edit -replace $(SWIG_LNAME)=../$(SWIG_LNAME)&&\
	$(GO_BIN) mod edit -replace utest_help=../utest_help;fi&&\
	$(GO_BIN) mod tidy $(Q_ERR)
utest_go_sig: export CGO_LDFLAGS+=$(PWD)/$(LIB_NAME_SO) $(PWD)/$(LIBUTEST)
utest_go_sig: export CGO_CXXFLAGS+=-I$(PWD)/utest
utest_go_sig: $(GO_D)/sig_unit_test/go.mod
	$(call Q_UTEST,GO SIG)
	export LD_PRELOAD="$(PWD)/$(LIB_NAME_SO)":"$(PWD)/$(LIBUTEST)"
	cd $(GO_D)/sig_unit_test&&$(GO_BIN) test .
utest_go0: export CGO_LDFLAGS+=$(PWD)/$(LIB_NAME_SO)
utest_go0: $(GO_D)/unit_test/go.mod
	$(call Q_UTEST,GO)export LD_PRELOAD="$(PWD)/$(LIB_NAME_SO)"
	cd $(GO_D)/unit_test&&$(GO_BIN) test .
utest_go: utest_go0 utest_go_sig

# Restore $(SWIG_NAME).h include after converting to <$(SWIG_LNAME)/xx.h>
SWIG_INC_IN:=$(c_inc) <$(SWIG_LNAME)/$(SWIG_NAME).h>
SWIG_INC_OUT:=$(c_inc) "$(SWIG_NAME).h"

install_go:
	$Q$(INSTALL_FOLDER) $(DESTDIR)$(GOROOT)/src
	cp -a $(GO_D)/$(SWIG_LNAME) $(DESTDIR)$(GOROOT)/src
	$(RM) $(DESTDIR)$(GOROOT)/src/$(SWIG_LNAME)/go.mod
	$(SED) -i 's@^\s*$(c_inc) "\([^.]\+\.h\)"@$(c_inc) <$(SWIG_LNAME)/\1>@'\
	  $(DESTDIR)$(GOROOT)/src/$(SWIG_LNAME)/$(SWIG_NAME).cpp
	$(SED) -i 's@^$(SWIG_INC_IN)@$(SWIG_INC_OUT)@'\
	  $(DESTDIR)$(GOROOT)/src/$(SWIG_LNAME)/$(SWIG_NAME).cpp
	$(SED) -i '1 i/* $(SPDXLI) $(SPDXBSD3)\n   $(SPDXCY) */\n'\
	  $(DESTDIR)$(GOROOT)/src/$(SWIG_LNAME)/*
	$(INSTALL_PROGRAM) -D $(GO_D)/phc_ctl/phc_ctl\
	  $(DESTDIR)$(sbindir)/phc_ctl$(TOOLS_EXT)
ifndef SKIP_CLKMGR
	cp -a $(GO_CLKMGR_DIR) $(DESTDIR)$(GOROOT)/src
	$(RM) $(DESTDIR)$(GOROOT)/src/$(CLKMGR_NAME)/go.mod
	$(SED) -i 's!$(c_inc)\s*\"pub/\([^"]\+\)\"!$(c_inc) <\1>!'\
	  $(DESTDIR)$(GOROOT)/src/$(CLKMGR_NAME)/*.cpp
	$(SED) -i '1 i/* $(SPDXLI) $(SPDXBSD3)\n   $(SPDXCY_INTEL) */\n'\
	  $(DESTDIR)$(GOROOT)/src/$(CLKMGR_NAME)/*
endif

uninstall_go:
	$Q$(RM) -R $(DESTDIR)$(GOROOT)/src/$(SWIG_LNAME) \
	  $(DESTDIR)$(GOROOT)/src/$(CLKMGR_NAME)

.DEFAULT_GOAL := help
.DELETE_ON_ERROR:

IVERILOG ?= iverilog
VVP ?= vvp
GTKWAVE ?= gtkwave
IVERILOG_FLAGS ?= -g2005

RTL := $(wildcard rtl/*.v)
BENCHES := $(patsubst testbench/%_tb.v,%,$(wildcard testbench/*_tb.v))
CIRCUITS := $(filter $(BENCHES),$(patsubst rtl/%.v,%,$(RTL)))

COMPILE := $(addprefix compile-,$(CIRCUITS))
RUN := $(addprefix run-,$(CIRCUITS))
WAVE := $(addprefix wave-,$(CIRCUITS))

.PHONY: help test clean $(CIRCUITS) $(COMPILE) $(RUN) $(WAVE) \
        $(addsuffix _tb,$(COMPILE) $(RUN) $(WAVE))

help:
	@printf '%s\n' 'Circuits: $(CIRCUITS)' \
	  'make <circuit>          Compile and run one simulation' \
	  'make compile-<circuit>  Compile one simulation' \
	  'make wave-<circuit>     Run one simulation and open its waveform' \
	  'make test               Run every discovered testbench' \
	  'make clean              Remove current build outputs'

build:
	mkdir -p "$@"

# Select the testbench explicitly, even if the RTL module name differs
# from its filename. Search rtl/ for any additional modules it instantiates.
build/%.vvp: rtl/%.v testbench/%_tb.v $(RTL) Makefile | build
	@printf 'Compiling %s\n' "$*"
	@$(IVERILOG) $(IVERILOG_FLAGS) -I rtl -y rtl -s "$*_tb" -o "$@" \
	  "rtl/$*.v" "testbench/$*_tb.v" || { \
	    status=$$?; printf 'Compilation failed for %s (exit %s)\n' "$*" "$$status" >&2; exit "$$status"; \
	  }

$(COMPILE): compile-%: build/%.vvp
$(RUN): run-%: %
$(addsuffix _tb,$(COMPILE)): compile-%_tb: compile-%
$(addsuffix _tb,$(RUN)): run-%_tb: run-%
$(addsuffix _tb,$(WAVE)): wave-%_tb: wave-%

$(CIRCUITS): %: build/%.vvp
	@printf 'Running %s\n' "$*"
	@cd build && rm -f -- "$*.vcd" && $(VVP) -N "./$*.vvp" || { \
	  status=$$?; printf 'Simulation failed for %s (exit %s)\n' "$*" "$$status" >&2; exit "$$status"; \
	}

$(WAVE): wave-%: %
	@test -s "build/$*.vcd" || { printf 'No waveform produced at build/%s.vcd\n' "$*" >&2; exit 1; }
	$(GTKWAVE) "build/$*.vcd"

# Continue after each failure so the full suite still runs.
test:
	@test -n "$(CIRCUITS)" || { printf '%s\n' 'No matching RTL/testbench pairs found' >&2; exit 1; }
	@status=0; \
	for circuit in $(CIRCUITS); do \
	  $(MAKE) --no-print-directory "$$circuit" || status=1; \
	done; \
	exit "$$status"

clean:
	@if [ -d build ]; then \
	  find build -maxdepth 1 -type f \( -name '*.vvp' -o -name '*.vcd' -o -name '*_sim' \) -delete; \
	fi

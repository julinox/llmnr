.DEFAULT_GOAL := all

server:
	$(MAKE) -C server

client:
	$(MAKE) -C client

deb-server: server
	bash packaging/llmnrd/build.sh

deb-client: client
	bash packaging/llmnrc/build.sh

deb: deb-server deb-client

all: server client

clean:
	$(MAKE) -C server clean
	$(MAKE) -C client clean
	rm -rf dist

.PHONY: all server client deb deb-server deb-client clean

# LLMNR

LLMNR (Link-Local Multicast Name Resolution, RFC 4795) is a peer-to-peer
protocol for resolving host names on the local network without a DNS
server. This is a full implementation in C for GNU/Linux: the server
(responder) daemon and the client (a glibc NSS module).

## How it works

The server watches the local interfaces, claims the machine's host name
(and FQDN, if a domain name is set) and answers LLMNR queries for those
names. Name conflicts are detected and resolved following RFC 4795.

The client sends LLMNR queries on behalf of the system's name resolution
functions (e.g. `getaddrinfo()`) and caches the answers according to
their TTL.

## Installation

### Debian / Ubuntu

Download both `.deb` files from the release page and install them:

```bash
sudo apt install ./llmnrd_1.0.0_amd64.deb ./llmnrc_1.0.0_amd64.deb
```

`llmnrd` installs and starts the responder; `llmnrc` installs the NSS module
and adds `llmnr` to the `hosts:` line in `/etc/nsswitch.conf`.

### Other distributions

Extract `llmnr-1.0.0-linux-amd64.tar.gz`.

Server (static binary):

```bash
sudo install -m 755 llmnrd /usr/sbin/llmnrd
sudo mkdir -p /etc/llmnr
sudo install -m 644 llmnrd.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now llmnrd
```

Client: on Linux, name resolution goes through NSS (Name Service Switch).
`getaddrinfo()` and friends read the `hosts:` line of `/etc/nsswitch.conf`
and ask each listed service in order. The client is a glibc NSS module, so
adding `llmnr` to that line makes every program resolve names over LLMNR:

```bash
LIBDIR=$(dirname "$(ldconfig -p | awk '/libc\.so\.6 /{print $NF; exit}')")
sudo install -m 644 libnss_llmnr.so.2.1 "$LIBDIR/"
sudo ln -sf libnss_llmnr.so.2.1 "$LIBDIR/libnss_llmnr.so.2"
sudo ldconfig
sudo sed -i '/^hosts:/ s/$/ llmnr/' /etc/nsswitch.conf
```

The client requires glibc (not available on musl systems such as Alpine).
Test with `getent hosts <name>`.

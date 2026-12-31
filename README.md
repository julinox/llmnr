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

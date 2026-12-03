depth=0 C=US, ST=California, L=San Francisco, O=BadSSL, CN=*.badssl.com
verify error:num=18:self-signed certificate
verify return:1
depth=0 C=US, ST=California, L=San Francisco, O=BadSSL, CN=*.badssl.com
verify return:1
CONNECTED(00000005)
---
Certificate chain
 0 s:C=US, ST=California, L=San Francisco, O=BadSSL, CN=*.badssl.com
   i:C=US, ST=California, L=San Francisco, O=BadSSL, CN=*.badssl.com
   a:PKEY: RSA, 2048 (bit); sigalg: sha256WithRSAEncryption
   v:NotBefore: Dec  1 21:01:42 2026 GMT; NotAfter: Nov 30 21:01:42 2028 GMT
---
Server certificate
-----BEGIN CERTIFICATE-----
MIIDeTCCAmGgAwIBAgIJAKVjbaNOAzSGMA0GCSqGSIb3DQEBCwUAMGIxCzAJBgNV
BAYTAlVTMRMwEQYDVQQIDApDYWxpZm9ybmlhMRYwFAYDVQQHDA1TYW4gRnJhbmNp
c2NvMQ8wDQYDVQQKDAZCYWRTU0wxFTATBgNVBAMMDCouYmFkc3NsLmNvbTAeFw0y
NjEyMDEyMTAxNDJaFw0yODExMzAyMTAxNDJaMGIxCzAJBgNVBAYTAlVTMRMwEQYD
VQQIDApDYWxpZm9ybmlhMRYwFAYDVQQHDA1TYW4gRnJhbmNpc2NvMQ8wDQYDVQQK
DAZCYWRTU0wxFTATBgNVBAMMDCouYmFkc3NsLmNvbTCCASIwDQYJKoZIhvcNAQEB
BQADggEPADCCAQoCggEBAMIE7PiM7gTCs9hQ1XBYzJMY61yoaEmwIrX5lZ6xKyx2
PmzAS2BMTOqytMAPgLaw+XLJhgL5XEFdEyt/ccRLvOmULlA3pmccYYz2QULFRtMW
hyefdOsKnRFSJiFzbIRMeVXk0WvoBj1IFVKtsyjbqv9u/2CVSndrOfEk0TG23U3A
xPxTuW1CrbV8/q71FdIzSOciccfCFHpsKOo3St/qbLVytH5aohbcabFXRNsKEqve
ww9HdFxBIuGa+RuT5q0iBikusbpJHAwnnqP7i/dAcgCskgjZjFeEU4EFy+b+a1SY
QCeFxxC7c3DvaRhBB0VVfPlkPz0sw6l865MaTIbRyoUCAwEAAaMyMDAwCQYDVR0T
BAIwADAjBgNVHREEHDAaggwqLmJhZHNzbC5jb22CCmJhZHNzbC5jb20wDQYJKoZI
hvcNAQELBQADggEBAKro67ccspbyDtv9GuX4gSAlmSZLp9rGntaIniEZ6k2yr2Nl
DusVXK6MolrSPiqHzZD4ZP6detMUQCiRHlgTMNE4emJzewt5tJDg+iA1qYPTrwQ9
KfI14sDUhDhtv2Et5toy8VuQz9tZrmEdbTPUpMuq3tZYmgMiHz42ohjCt38zu8X/
pPyTMpfFbNnwVnLBaNDTp2iTqJiKiS1FpHhPn2pB/Azn2FtTtYO+V7k3opzBsW5U
RUd/3lGT1D5EjL/XH2HqN4L1HB8AYxEdfUMqdXNg/SkAogyiC1GFzu1IEETDTpKm
5mQjzvrMAN3Q9O0N07kXGYYscEZAXsAyKx+As+0=
-----END CERTIFICATE-----
subject=C=US, ST=California, L=San Francisco, O=BadSSL, CN=*.badssl.com
issuer=C=US, ST=California, L=San Francisco, O=BadSSL, CN=*.badssl.com
---
No client certificate CA names sent
Peer signing digest: SHA512
Peer signature type: rsa_pkcs1_sha512
Peer Temp Key: DH, 2048 bits
---
SSL handshake has read 2041 bytes and written 1849 bytes
Verification error: self-signed certificate
---
New, TLSv1.2, Cipher is DHE-RSA-AES128-GCM-SHA256
Protocol: TLSv1.2
Server public key is 2048 bit
Secure Renegotiation IS supported
Compression: NONE
Expansion: NONE
No ALPN negotiated
SSL-Session:
    Protocol  : TLSv1.2
    Cipher    : DHE-RSA-AES128-GCM-SHA256
    Session-ID: 80C9BFFFFC4B6D873CF78B33C65664B90960D274FA4D1B376D2C2FF77C97F849
    Session-ID-ctx: 
    Master-Key: 11025DC85A50260FF557E4D070D3365A7F295A0EF6FFEC0DACBB91865F797681F94C11559E76468F1101C6A28E8BA2DB
    PSK identity: None
    PSK identity hint: None
    SRP username: None
    TLS session ticket lifetime hint: 300 (seconds)
    TLS session ticket:

    Start Time: 1796297855
    Timeout   : 7200 (sec)
    Verify return code: 18 (self-signed certificate)
    Extended master secret: no
---
ECH: NOT CONFIGURED: -103
---
DONE

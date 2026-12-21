namespace os_keyring_core;

import std;

inline fn key_hash(svc: const u8[:], acct: const u8[:]) -> i64 {
    var h: i64 = 17;
    for i in 0..svc.len { h = (h * 31 + svc[i]) % 1000000007; }
    h = (h * 31 + 58) % 1000000007;
    for i in 0..acct.len { h = (h * 31 + acct[i]) % 1000000007; }
    return h;
}

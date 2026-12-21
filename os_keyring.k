namespace os_keyring;

import std;
import .internal.os_keyring_core;

struct Keyring {
    daemon_up:   bool   = true,
    unlocked:    bool   = true,
    count:       i64    = 0,
    keys:        i64[8] = [0; 8],
    secret_lens: i64[8] = [0; 8],
}

struct SecretEntry {
    ok:         bool = false,
    rc:         i64  = 0,
    secret_len: i64  = 0,
}

inline fn keyring_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "desktop keyring service unavailable"; }
    if rc == 2 { return "keyring vault is locked"; }
    return "secret entry not found or empty key";
}

inline fn put_secret(k: Keyring&, svc: const u8[:], acct: const u8[:], slen: i64) -> bool {
    if !k.daemon_up || !k.unlocked || svc.len == 0 || acct.len == 0 || slen <= 0 || k.count >= 8 { return false; }
    k.keys[(k.count) & 7] = os_keyring_core::key_hash(svc, acct);
    k.secret_lens[(k.count) & 7] = slen;
    k.count += 1;
    return true;
}

inline fn get_secret(k: const Keyring&, svc: const u8[:], acct: const u8[:]) -> SecretEntry {
    if !k.daemon_up {
        return SecretEntry { ok: false, rc: 1, secret_len: 0 };
    }
    if !k.unlocked {
        return SecretEntry { ok: false, rc: 2, secret_len: 0 };
    }
    if svc.len == 0 || acct.len == 0 {
        return SecretEntry { ok: false, rc: 3, secret_len: 0 };
    }
    let h = os_keyring_core::key_hash(svc, acct);
    for i in 0..k.count {
        if k.keys[(i) & 7] == h {
            return SecretEntry { ok: true, rc: 0, secret_len: k.secret_lens[(i) & 7] };
        }
    }
    return SecretEntry { ok: false, rc: 3, secret_len: 0 };
}

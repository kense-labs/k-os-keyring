import std;
import os_keyring from "..";

fn main() {
    var k = os_keyring::Keyring { daemon_up: true, unlocked: true, .. };
    assert(os_keyring::put_secret(k, "kchat", "alice", 32));
    let s = os_keyring::get_secret(k, "kchat", "alice");
    assert(s.ok && s.secret_len == 32);

    k.unlocked = false;
    let locked = os_keyring::get_secret(k, "kchat", "alice");
    assert(!locked.ok && locked.rc == 2);
    assert(os_keyring::keyring_diagnostic(locked.rc) == "keyring vault is locked");
    assert(os_keyring::keyring_diagnostic(99) == "secret entry not found or empty key");
    k.unlocked = true;
    let e3a = os_keyring::get_secret(k, "", "alice");
    assert(!e3a.ok && e3a.rc == 3);
    let e3b = os_keyring::get_secret(k, "kchat", "missing");
    assert(!e3b.ok && e3b.rc == 3);
    k.daemon_up = false;
    let e1 = os_keyring::get_secret(k, "kchat", "alice");
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}

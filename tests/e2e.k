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
    print("E2E OK");
}

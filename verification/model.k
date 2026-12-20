import std;
import os_keyring from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for up in 0..2 {
        for unl in 0..2 {
            for qi in 0..4 {
                var k = os_keyring::Keyring { daemon_up: true, unlocked: true, .. };
                let _ = os_keyring::put_secret(k, "app", "u1", 24);
                k.daemon_up = up == 1;
                k.unlocked = unl == 1;
                let acct = if qi == 0 { "" } else if qi == 1 { "u1" } else if qi == 2 { "u2" } else { "u1" };
                let svc = if qi == 3 { "other" } else { "app" };
                let exp = up == 1 && unl == 1 && qi == 1;
                let r = os_keyring::get_secret(k, svc, acct);
                let post = if exp { r.rc == 0 && r.secret_len == 24 } else { r.rc > 0 && r.secret_len == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}

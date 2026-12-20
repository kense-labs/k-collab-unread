import std;
import collab_unread from "..";

fn main() {
    var c = collab_unread::ReadCursor { read_seq: 5, latest_seq: 10 };
    let r = collab_unread::mark_read(c, 8);
    assert(r.ok && r.read_seq == 8 && r.unread_left == 2);

    let reg = collab_unread::mark_read(c, 6);
    assert(!reg.ok && reg.rc == 1 && c.read_seq == 8);
    assert(collab_unread::unread_diagnostic(reg.rc) == "cursor_regression_or_beyond_latest");
    print("E2E OK");
}

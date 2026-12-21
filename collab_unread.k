namespace collab_unread;

import std;
import .internal.collab_unread_core;

struct ReadCursor {
    read_seq:   i64 = 0,
    latest_seq: i64 = 0,
}

struct MarkReadResult {
    ok:          bool = false,
    rc:          i64  = 0,
    read_seq:    i64  = 0,
    unread_left: i64  = 0,
}

inline fn unread_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "cursor_regression_or_beyond_latest";
}

inline fn mark_read(cur: ReadCursor&, target_seq: i64) -> MarkReadResult {
    if target_seq < cur.read_seq || target_seq > cur.latest_seq {
        return MarkReadResult { ok: false, rc: 1, read_seq: cur.read_seq, unread_left: collab_unread_core::calc_unread(cur.latest_seq, cur.read_seq) };
    }
    cur.read_seq = target_seq;
    return MarkReadResult { ok: true, rc: 0, read_seq: cur.read_seq, unread_left: collab_unread_core::calc_unread(cur.latest_seq, cur.read_seq) };
}

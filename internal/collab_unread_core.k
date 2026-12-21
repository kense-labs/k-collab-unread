namespace collab_unread_core;

import std;

inline fn calc_unread(latest: i64, read: i64) -> i64 {
    return if latest > read { latest - read } else { 0 };
}

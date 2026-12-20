import std;
import collab_unread from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let reads:   const i64[2] = [3, 6];
    let targets: const i64[8] = [0, 2, 3, 5, 6, 8, 10, 12];
    for ri in 0..2 {
        for ti in 0..8 {
            var c = collab_unread::ReadCursor { read_seq: reads[ri], latest_seq: 10 };
            let exp = targets[ti] >= reads[ri] && targets[ti] <= 10;
            let r = collab_unread::mark_read(c, targets[ti]);
            let post = if exp {
                r.rc == 0 && c.read_seq == targets[ti] && r.unread_left == 10 - targets[ti]
            } else {
                r.rc == 1 && c.read_seq == reads[ri]
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}

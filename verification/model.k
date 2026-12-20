import std;
import mem_stats from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let d1s = [0, 8, 16];
    let d2s = [-16, -8, 8, 16];
    let d3s = [-16, 8];
    for a in 0..3 {
        for b in 0..4 {
            for c in 0..2 {
                let x = d1s[a];
                let y = d2s[b];
                let z = d3s[c];
                let arr = [x, y, z];
                let l1 = x;
                let l2 = l1 + y;
                let l3 = l2 + z;
                let exp = x != 0 && y != 0 && z != 0 && l1 >= 0 && l2 >= 0 && l3 >= 0;
                var wp = l1;
                if l2 > wp { wp = l2; }
                if l3 > wp { wp = l3; }
                let r = mem_stats::sum_allocations(arr[..]);
                let post = if exp {
                    r.rc == 0 && r.live_bytes == l3 && r.peak_bytes == wp && r.total_alloc - r.total_free == l3
                } else {
                    r.rc > 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}

import std;
import mem_stats from "..";

fn main() {
    let ev = [16, 24, -10, 8];
    let s = mem_stats::sum_allocations(ev[..]);
    assert(s.ok && s.total_alloc == 48 && s.total_free == 10 && s.live_bytes == 38 && s.peak_bytes == 40);

    let bad = [10, -12];
    let r = mem_stats::sum_allocations(bad[..]);
    assert(!r.ok && r.rc == 2);
    assert(mem_stats::stats_diagnostic(r.rc) == "free exceeds live allocation balance");

    let empty: i64[0] = [];
    let e = mem_stats::sum_allocations(empty[..]);
    assert(!e.ok && e.rc == 1);
    let z = [10, 0, 5];
    let ez = mem_stats::sum_allocations(z[..]);
    assert(!ez.ok && ez.rc == 1);
    print("E2E OK");
}

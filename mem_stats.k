namespace mem_stats;

import std;
import .internal.mem_stats_core;

struct AllocSummary {
    ok:          bool = false,
    rc:          i64  = 0,
    total_alloc: i64  = 0,
    total_free:  i64  = 0,
    live_bytes:  i64  = 0,
    peak_bytes:  i64  = 0,
}

inline fn stats_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty trace or zero-byte event"; }
    return "free exceeds live allocation balance";
}

// positive delta = alloc, negative delta = free
inline fn sum_allocations(deltas: const i64[:]) -> AllocSummary {
    if deltas.len == 0 {
        return AllocSummary { ok: false, rc: 1, .. };
    }
    var live:  i64 = 0;
    var peak:  i64 = 0;
    var tot_a: i64 = 0;
    var tot_f: i64 = 0;
    for i in 0..deltas.len {
        let delta = deltas[i];
        if delta == 0 {
            return AllocSummary { ok: false, rc: 1, .. };
        }
        if !mem_stats_core::is_valid_step(live, delta) {
            return AllocSummary { ok: false, rc: 2, .. };
        }
        if delta > 0 {
            tot_a += delta;
        } else {
            tot_f += -delta;
        }
        live += delta;
        if live > peak { peak = live; }
    }
    return AllocSummary { ok: true, rc: 0, total_alloc: tot_a, total_free: tot_f, live_bytes: live, peak_bytes: peak };
}

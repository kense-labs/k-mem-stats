namespace mem_stats_core;

import std;

inline fn is_valid_step(live: i64, delta: i64) -> bool {
    return delta != 0 && live + delta >= 0;
}

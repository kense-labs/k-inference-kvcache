namespace inference_kvcache_core;

import std;

inline fn pages_for(tokens: i64, page_size: i64) -> i64 {
    if tokens <= 0 { return 0; }
    return (tokens + page_size - 1) / page_size;
}

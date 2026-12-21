namespace inference_kvcache;

import std;
import .internal.inference_kvcache_core;

struct KvPool {
    total_pages: i64 = 8,
    used_pages:  i64 = 0,
    page_size:   i64 = 16,
    seq_tokens:  i64 = 0,
}

struct ReserveOut {
    ok:         bool = false,
    rc:         i64  = 0,
    new_pages:  i64  = 0,
    free_pages: i64  = 0,
    seq_tokens: i64  = 0,
}

inline fn kvcache_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid kvcache pool or token request"; }
    return "out of KV-cache pages";
}

inline fn reserve_tokens(pool: KvPool&, add_tokens: i64) -> ReserveOut {
    if pool.total_pages < 1 || pool.page_size < 1 || pool.used_pages < 0 || pool.used_pages > pool.total_pages || add_tokens < 1 {
        return ReserveOut { ok: false, rc: 1, .. };
    }
    let cur_pages = inference_kvcache_core::pages_for(pool.seq_tokens, pool.page_size);
    let target_pages = inference_kvcache_core::pages_for(pool.seq_tokens + add_tokens, pool.page_size);
    let need_pages = target_pages - cur_pages;
    let free_pages = pool.total_pages - pool.used_pages;
    if need_pages > free_pages {
        return ReserveOut { ok: false, rc: 2, new_pages: 0, free_pages: free_pages, seq_tokens: pool.seq_tokens };
    }
    pool.used_pages += need_pages;
    pool.seq_tokens += add_tokens;
    return ReserveOut {
        ok:         true,
        rc:         0,
        new_pages:  need_pages,
        free_pages: pool.total_pages - pool.used_pages,
        seq_tokens: pool.seq_tokens,
    };
}

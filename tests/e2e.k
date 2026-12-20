import std;
import inference_kvcache from "..";

fn main() {
    var p = inference_kvcache::KvPool { total_pages: 2, used_pages: 0, page_size: 4, seq_tokens: 0 };
    let r1 = inference_kvcache::reserve_tokens(p, 5);
    assert(r1.ok && r1.new_pages == 2 && r1.free_pages == 0 && r1.seq_tokens == 5);
    let r2 = inference_kvcache::reserve_tokens(p, 3);
    assert(r2.ok && r2.new_pages == 0 && r2.seq_tokens == 8);
    let r3 = inference_kvcache::reserve_tokens(p, 1);
    assert(!r3.ok && r3.rc == 2);
    assert(inference_kvcache::kvcache_diagnostic(r3.rc) == "out of KV-cache pages");

    let b1 = inference_kvcache::reserve_tokens(p, 0);
    assert(!b1.ok && b1.rc == 1);
    assert(inference_kvcache::kvcache_diagnostic(0) == "ok");
    assert(inference_kvcache::kvcache_diagnostic(1) == "invalid kvcache pool or token request");
    print("E2E OK");
}

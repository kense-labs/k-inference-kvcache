import std;
import inference_kvcache from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for used in 0..4 {
        for add_t in 1..6 {
            var p = inference_kvcache::KvPool { total_pages: 3, used_pages: used, page_size: 2, seq_tokens: 0 };
            let res = inference_kvcache::reserve_tokens(p, add_t);
            let need = (add_t + 1) / 2;
            let expected = need <= (3 - used);
            let post = if expected {
                res.rc == 0 && p.used_pages == used + need && p.seq_tokens == add_t
            } else {
                res.rc == 2 && p.used_pages == used
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}

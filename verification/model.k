import std;
import audio_buffer from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let frms: i64[4] = [0, 4, 6, 10];
    for fi in 0..4 {
        for u_i in 0..2 {
            let fr = frms[fi];
            let used: i64 = if u_i == 0 { 10 } else { 12 };
            var rb = audio_buffer::AudioRing { capacity: 16, used: used, write_pos: used };
            let res = audio_buffer::enqueue_audio(rb, fr);
            let exp = (fr > 0) && (fr <= 16 - used);
            let post = if exp {
                res.rc == 0 && rb.used == used + fr && rb.write_pos == (used + fr) % 16
            } else {
                res.rc > 0 && rb.used == used
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}

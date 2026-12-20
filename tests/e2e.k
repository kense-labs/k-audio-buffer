import std;
import audio_buffer from "..";

fn main() {
    var rb = audio_buffer::AudioRing { capacity: 16, used: 10, write_pos: 12 };
    let r = audio_buffer::enqueue_audio(rb, 6);
    assert(r.ok && r.used == 16 && r.write_pos == 2);

    let e = audio_buffer::enqueue_audio(rb, 1);
    assert(!e.ok && e.rc == 2 && rb.used == 16 && rb.write_pos == 2);
    assert(audio_buffer::buffer_diagnostic(e.rc) == "audio_ring_overflow");
    print("E2E OK");
}

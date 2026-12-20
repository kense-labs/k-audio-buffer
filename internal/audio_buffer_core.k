namespace audio_buffer_core;

import std;

fn wrap_ptr(pos: i64, delta: i64, cap: i64) -> i64 {
    return (pos + delta) % cap;
}

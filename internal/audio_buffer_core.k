namespace audio_buffer_core;

import std;

inline fn wrap_ptr(pos: i64, delta: i64, cap: i64) -> i64 {
    let s = pos + delta; return if s >= cap { s - cap } else { s };
}

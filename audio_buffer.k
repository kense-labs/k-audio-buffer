namespace audio_buffer;

import std;
import .internal.audio_buffer_core;

struct AudioRing {
    capacity:  i64 = 64,
    used:      i64 = 0,
    write_pos: i64 = 0,
}

struct EnqueueResult {
    ok:        bool = false,
    rc:        i64  = 0,
    used:      i64  = 0,
    write_pos: i64  = 0,
}

inline fn buffer_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_ring_or_frames"; }
    if rc == 2 { return "audio_ring_overflow"; }
    return "unknown_error";
}

inline fn enqueue_audio(ring: AudioRing&, frames: i64) -> EnqueueResult {
    if ring.capacity <= 0 || ring.used < 0 || ring.used > ring.capacity || frames <= 0 {
        return EnqueueResult { ok: false, rc: 1, .. };
    }
    if frames > ring.capacity - ring.used {
        return EnqueueResult { ok: false, rc: 2, .. };
    }
    ring.used += frames;
    ring.write_pos = audio_buffer_core::wrap_ptr(ring.write_pos, frames, ring.capacity);
    return EnqueueResult { ok: true, rc: 0, used: ring.used, write_pos: ring.write_pos };
}

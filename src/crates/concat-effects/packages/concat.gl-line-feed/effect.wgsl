// SPDX-License-Identifier: MIT
// LineFeed from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: i32 = 6i;

const glt_cells: i32 = 24i;

const glt_cursor: vec4<f32> = vec4<f32>(0.62f, 1f, 0.72f, 1f);

const glt_FEED: f32 = 0.3f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n: f32 = 6f;
    var u: f32;
    var k: f32;
    var f: f32;
    var s: f32;
    var local: f32;
    var feed: f32;
    var y: f32;
    var b: vec4<f32>;
    var row: f32;
    var c: f32 = 24f;
    var typed: f32;
    var local_1: f32;
    var local_2: f32;
    var head: f32;
    var cell: f32;
    var local_3: vec4<f32>;
    var col: vec4<f32>;
    var ly: f32;
    var lit: f32;
    var local_4: f32;
    var box: f32;

    uv_1 = uv;
    let _e12 = glt_progress;
    let _e13 = n;
    u = (_e12 * _e13);
    let _e16 = u;
    let _e18 = n;
    k = min(floor(_e16), (_e18 - 1f));
    let _e23 = u;
    let _e24 = k;
    f = (_e23 - _e24);
    let _e27 = f;
    s = clamp((_e27 / glt_FEED), 0f, 1f);
    let _e33 = s;
    if (_e33 < 0.55f) {
        let _e39 = s;
        local = (1.06f * smoothstep(0f, 0.55f, _e39));
    } else {
        let _e46 = s;
        local = (1.06f - (0.06f * smoothstep(0.55f, 1f, _e46)));
    }
    let _e51 = local;
    feed = _e51;
    let _e54 = uv_1;
    let _e57 = k;
    let _e58 = feed;
    let _e60 = n;
    y = ((1f - _e54.y) + ((_e57 + _e58) / _e60));
    let _e64 = y;
    if (_e64 < 1f) {
        let _e67 = uv_1;
        let _e70 = y;
        let _e73 = glt_getFromColor(vec2<f32>(_e67.x, (1f - _e70)));
        return _e73;
    }
    let _e74 = uv_1;
    let _e77 = y;
    let _e81 = glt_getToColor(vec2<f32>(_e74.x, abs((2f - _e77))));
    b = _e81;
    let _e83 = y;
    let _e86 = n;
    let _e89 = n;
    row = min(floor(((_e83 - 1f) * _e86)), (_e89 - 1f));
    let _e97 = f;
    typed = clamp(((_e97 - glt_FEED) / 0.7f), 0f, 1f);
    let _e107 = row;
    let _e108 = k;
    if (_e107 < _e108) {
        let _e110 = c;
        local_2 = (_e110 + 1f);
    } else {
        let _e113 = row;
        let _e114 = k;
        if (_e113 > _e114) {
            local_1 = -1f;
        } else {
            let _e118 = typed;
            let _e119 = c;
            local_1 = floor((_e118 * (_e119 + 1f)));
        }
        let _e125 = local_1;
        local_2 = _e125;
    }
    let _e127 = local_2;
    head = _e127;
    let _e129 = uv_1;
    let _e131 = c;
    cell = floor((_e129.x * _e131));
    let _e135 = cell;
    let _e136 = head;
    if (_e135 < _e136) {
        let _e138 = b;
        local_3 = _e138;
    } else {
        let _e139 = b;
        let _e142 = (_e139.xyz * 0.16f);
        let _e143 = b;
        local_3 = vec4<f32>(_e142.x, _e142.y, _e142.z, _e143.w);
    }
    let _e150 = local_3;
    col = _e150;
    let _e152 = y;
    let _e155 = n;
    ly = fract(((_e152 - 1f) * _e155));
    let _e160 = s;
    lit = step(0.5f, _e160);
    let _e163 = cell;
    let _e164 = head;
    if (_e163 == _e164) {
        local_4 = 1f;
    } else {
        local_4 = 0f;
    }
    let _e169 = local_4;
    let _e171 = ly;
    let _e174 = ly;
    let _e178 = lit;
    box = (((_e169 * step(0.1f, _e171)) * step(_e174, 0.9f)) * _e178);
    let _e181 = col;
    let _e183 = box;
    return mix(_e181, glt_cursor, vec4(((0.9f * _e183) * 1f)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}

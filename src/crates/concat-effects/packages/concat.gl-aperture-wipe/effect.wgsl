// SPDX-License-Identifier: MIT
// ApertureWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_blades: i32 = 6i;

const glt_rotation: f32 = 60f;

const glt_shadow: f32 = 0.5f;

const glt_AA: f32 = 0.006f;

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
    var q: vec2<f32>;
    var n: f32 = 6f;
    var sector: f32;
    var turn: f32;
    var r: f32;
    var dist: f32 = -1000f;
    var seam: f32 = 0f;
    var i: i32 = 0i;
    var angle: f32;
    var d: f32;
    var next: f32;
    var s: f32;
    var rim: f32;
    var shade: f32;
    var from_: vec4<f32>;

    uv_1 = uv;
    let _e9 = uv_1;
    let _e13 = glt_ratio;
    let _e18 = glt_ratio;
    q = (((_e9 - vec2(0.5f)) * vec2<f32>(_e13, 1f)) / vec2((0.5f * length(vec2<f32>(_e18, 1f)))));
    let _e35 = n;
    sector = (6.2831855f / _e35);
    let _e40 = glt_progress;
    turn = (1.0471976f * _e40);
    let _e48 = glt_progress;
    r = mix(-0.006f, 1.006f, _e48);
    loop {
        let _e58 = i;
        if !((_e58 < 12i)) {
            break;
        }
        {
            let _e65 = i;
            let _e67 = n;
            if (f32(_e65) < _e67) {
                {
                    let _e69 = turn;
                    let _e70 = i;
                    let _e72 = sector;
                    angle = (_e69 + (f32(_e70) * _e72));
                    let _e76 = q;
                    let _e77 = angle;
                    let _e79 = angle;
                    let _e83 = r;
                    d = (dot(_e76, vec2<f32>(cos(_e77), sin(_e79))) - _e83);
                    let _e86 = q;
                    let _e87 = angle;
                    let _e88 = sector;
                    let _e91 = angle;
                    let _e92 = sector;
                    let _e97 = r;
                    next = (dot(_e86, vec2<f32>(cos((_e87 + _e88)), sin((_e91 + _e92)))) - _e97);
                    let _e100 = dist;
                    let _e101 = d;
                    dist = max(_e100, _e101);
                    let _e106 = d;
                    s = (1f - smoothstep(0f, 0.12f, -(_e106)));
                    let _e111 = seam;
                    let _e114 = d;
                    let _e117 = s;
                    let _e119 = s;
                    let _e122 = next;
                    seam = max(_e111, ((((1f - smoothstep(0f, glt_AA, _e114)) * _e117) * _e119) * smoothstep(0f, glt_AA, _e122)));
                }
            }
        }
        continuing {
            let _e62 = i;
            i = (_e62 + 1i);
        }
    }
    let _e129 = dist;
    rim = (1f - smoothstep(0f, 0.08f, _e129));
    let _e133 = rim;
    let _e134 = rim;
    let _e136 = seam;
    let _e141 = glt_progress;
    shade = ((glt_shadow * max((_e133 * _e134), _e136)) * smoothstep(0f, 0.1f, _e141));
    let _e145 = uv_1;
    let _e146 = glt_getFromColor(_e145);
    from_ = _e146;
    let _e148 = from_;
    let _e150 = from_;
    let _e153 = shade;
    let _e155 = (_e150.xyz * (1f - _e153));
    from_.x = _e155.x;
    from_.y = _e155.y;
    from_.z = _e155.z;
    let _e162 = from_;
    let _e163 = uv_1;
    let _e164 = glt_getToColor(_e163);
    let _e167 = dist;
    return mix(_e162, _e164, vec4((1f - smoothstep(0f, glt_AA, _e167))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}

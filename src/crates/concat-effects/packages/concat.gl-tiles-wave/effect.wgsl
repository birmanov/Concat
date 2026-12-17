// SPDX-License-Identifier: MIT
// TilesWave from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by numb3r23; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tileCount: vec2<i32> = vec2<i32>(8i, 8i);

const glt_flipX: bool = true;

const glt_flipY: bool = false;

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
    var tileSize: vec2<f32> = vec2<f32>(0.125f, 0.125f);
    var posInTile: vec2<f32>;
    var tileNum: vec2<f32>;
    var countTiles: f32 = 64f;
    var offset: f32;
    var timeOffset: f32;
    var sinTime: f32;
    var texC: vec2<f32>;
    var local: f32;
    var local_1: f32;
    var globalUV: vec2<f32>;
    var local_2: f32;
    var local_3: f32;
    var globalUV_1: vec2<f32>;

    uv_1 = uv;
    let _e22 = uv_1;
    posInTile = fract((_e22 * vec2<f32>(8f, 8f)));
    let _e32 = uv_1;
    tileNum = floor((_e32 * vec2<f32>(8f, 8f)));
    let _e51 = tileNum;
    let _e53 = tileNum;
    let _e61 = countTiles;
    offset = ((_e51.y + (_e53.x * 8f)) / _e61);
    let _e64 = glt_progress;
    let _e65 = offset;
    let _e67 = countTiles;
    timeOffset = clamp(((_e64 - _e65) * _e67), 0f, 0.5f);
    let _e74 = timeOffset;
    sinTime = (1f - abs(cos((fract(_e74) * 3.1415925f))));
    let _e82 = posInTile;
    texC = _e82;
    let _e84 = sinTime;
    if (_e84 <= 0.5f) {
        {
            if glt_flipX {
                {
                    let _e87 = texC;
                    let _e89 = sinTime;
                    let _e91 = texC;
                    let _e94 = sinTime;
                    if ((_e87.x < _e89) || (_e91.x > (1f - _e94))) {
                        let _e98 = uv_1;
                        let _e99 = glt_getFromColor(_e98);
                        return _e99;
                    }
                    let _e101 = texC;
                    if (_e101.x < 0.5f) {
                        let _e105 = texC;
                        let _e107 = sinTime;
                        let _e112 = sinTime;
                        local = (((_e105.x - _e107) * 0.5f) / (0.5f - _e112));
                    } else {
                        let _e115 = texC;
                        let _e122 = sinTime;
                        local = ((((_e115.x - 0.5f) * 0.5f) / (0.5f - _e122)) + 0.5f);
                    }
                    let _e128 = local;
                    texC.x = _e128;
                }
            }
            if glt_flipY {
                {
                    let _e129 = texC;
                    let _e131 = sinTime;
                    let _e133 = texC;
                    let _e136 = sinTime;
                    if ((_e129.y < _e131) || (_e133.y > (1f - _e136))) {
                        let _e140 = uv_1;
                        let _e141 = glt_getFromColor(_e140);
                        return _e141;
                    }
                    let _e143 = texC;
                    if (_e143.y < 0.5f) {
                        let _e147 = texC;
                        let _e149 = sinTime;
                        let _e154 = sinTime;
                        local_1 = (((_e147.y - _e149) * 0.5f) / (0.5f - _e154));
                    } else {
                        let _e157 = texC;
                        let _e164 = sinTime;
                        local_1 = ((((_e157.y - 0.5f) * 0.5f) / (0.5f - _e164)) + 0.5f);
                    }
                    let _e170 = local_1;
                    texC.y = _e170;
                }
            }
            let _e171 = tileNum;
            let _e172 = tileSize;
            let _e174 = texC;
            let _e175 = tileSize;
            globalUV = ((_e171 * _e172) + (_e174 * _e175));
            let _e179 = globalUV;
            let _e180 = glt_getFromColor(_e179);
            return _e180;
        }
    } else {
        {
            if glt_flipX {
                {
                    let _e181 = texC;
                    let _e183 = sinTime;
                    let _e185 = texC;
                    let _e188 = sinTime;
                    if ((_e181.x > _e183) || (_e185.x < (1f - _e188))) {
                        let _e192 = uv_1;
                        let _e193 = glt_getToColor(_e192);
                        return _e193;
                    }
                    let _e195 = texC;
                    if (_e195.x < 0.5f) {
                        let _e199 = texC;
                        let _e201 = sinTime;
                        let _e206 = sinTime;
                        local_2 = (((_e199.x - _e201) * 0.5f) / (0.5f - _e206));
                    } else {
                        let _e209 = texC;
                        let _e216 = sinTime;
                        local_2 = ((((_e209.x - 0.5f) * 0.5f) / (0.5f - _e216)) + 0.5f);
                    }
                    let _e222 = local_2;
                    texC.x = _e222;
                    let _e225 = texC;
                    texC.x = (1f - _e225.x);
                }
            }
            if glt_flipY {
                {
                    let _e228 = texC;
                    let _e230 = sinTime;
                    let _e232 = texC;
                    let _e235 = sinTime;
                    if ((_e228.y > _e230) || (_e232.y < (1f - _e235))) {
                        let _e239 = uv_1;
                        let _e240 = glt_getToColor(_e239);
                        return _e240;
                    }
                    let _e242 = texC;
                    if (_e242.y < 0.5f) {
                        let _e246 = texC;
                        let _e248 = sinTime;
                        let _e253 = sinTime;
                        local_3 = (((_e246.y - _e248) * 0.5f) / (0.5f - _e253));
                    } else {
                        let _e256 = texC;
                        let _e263 = sinTime;
                        local_3 = ((((_e256.y - 0.5f) * 0.5f) / (0.5f - _e263)) + 0.5f);
                    }
                    let _e269 = local_3;
                    texC.y = _e269;
                    let _e272 = texC;
                    texC.y = (1f - _e272.y);
                }
            }
            let _e275 = tileNum;
            let _e276 = tileSize;
            let _e278 = texC;
            let _e279 = tileSize;
            globalUV_1 = ((_e275 * _e276) + (_e278 * _e279));
            let _e283 = globalUV_1;
            let _e284 = glt_getToColor(_e283);
            return _e284;
        }
    }
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}

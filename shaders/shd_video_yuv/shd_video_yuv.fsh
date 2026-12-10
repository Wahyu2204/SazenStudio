varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform sampler2D v_chroma;

void main()
{
    float y = texture2D(
        gm_BaseTexture, v_vTexcoord
    ).r;

    vec2 uv = texture2D(
        v_chroma, v_vTexcoord
    ).rg;

    y = 1.164383 * (y - 16.0 / 255.0);

    float u = uv.r - 128.0 / 255.0;
    float v = uv.g - 128.0 / 255.0;

    vec3 rgb;

    rgb.r = y + 1.792741 * v;
    rgb.g = y - 0.213249 * u - 0.532909 * v;
    rgb.b = y + 2.112402 * u;

    gl_FragColor =
        vec4(clamp(rgb, 0.0, 1.0), 1.0)
        * v_vColour;
}
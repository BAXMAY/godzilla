precision mediump float;

varying vec2 v_texCoord;
uniform vec4 vColor;

const float PI = 3.14159265359;

float sdCircle( vec2 p, float r )
{
    return length(p) - r;
}

float sdArc( in vec2 p, in vec2 sc, in float ra, float rb )
{
    // sc is the sin/cos of the arc's aperture
    p.x = abs(p.x);
    return ((sc.y*p.x>sc.x*p.y) ? length(p-sc*ra) :
                                  abs(length(p)-ra)) - rb;
}

float sdRemainingArc( in vec2 p, in vec2 sc, in float ra, float rb )
{
    // sc is the sin/cos of the arc's aperture
    p.x = abs(p.x);
    return ((sc.y*p.x<sc.x*p.y) ? length(p-sc*ra) :
                                  abs(length(p)-ra)) - rb;
}

void main() {
    vec2 uv = v_texCoord;
    vec2 st = 2.0 * (uv - 0.5);

    vec2 sc = vec2(sin(PI / 2.0), cos(PI / 2.0));
    vec3 col = vec3(0.0, 0.0, 1.0);

    float d = sdArc(st, sc, 0.5, 0.1);
    if (d <= 0.0) {
        col = vColor.rgb;
        col *= 1.0 - exp(-6.0*abs(d));
        col *= 0.8 + 0.2*cos(150.0*d);
        col = mix( col, vec3(1.0), 1.0 - smoothstep(0.0,0.01,abs(d)) );
        gl_FragColor = vec4(col, 1.0);
        return;
    }

    sc = vec2(sin(PI / 2.0 + PI / 6.0), cos(PI / 2.0 + PI / 6.0));
    d = sdRemainingArc(st, sc, 0.5, 0.1);
    if (d <= 0.0) {
        col = vec3(0.65,0.85,1.0);
        col *= 1.0 - exp(-6.0*abs(d));
        col *= 0.8 + 0.2*cos(150.0*d);
        col = mix( col, vec3(1.0), 1.0 - smoothstep(0.0,0.01,abs(d)) );
        gl_FragColor = vec4(col, 1.0);
        return;
    }

    d = sdCircle( st, 0.3 );
    if (d <= 0.0) {
        col = vec3(0.65,0.85,1.0);
        col *= 1.0 - exp(-6.0*abs(d));
        col *= 0.8 + 0.2*cos(150.0*d);
        col = mix( col, vec3(1.0), 1.0 - smoothstep(0.0,0.01,abs(d)) );
        gl_FragColor = vec4(col, 1.0);
        return;
    }

    col *= 1.0 - exp(-6.0*abs(d));
    col *= 0.8 + 0.2*cos(150.0*d);
    col = mix( col, vec3(1.0), 1.0 - smoothstep(0.0,0.01,abs(d)) );
    gl_FragColor = vec4(col, 1.0);
}

#define VERTEX_COUNT IniParams[0].x
Texture1D<float4> IniParams : register(t120);

struct t0_t {
    float3 position;
    float3 normal;
    float4 tangent;
};
struct t1_t {
    float4 weight;
    uint4  index;
};

StructuredBuffer<t0_t>     t0 : register(t0);
StructuredBuffer<t1_t>     t1 : register(t1);
StructuredBuffer<float4x4> t2 : register(t2);

RWByteAddressBuffer output : register(u0);

[numthreads(64, 1, 1)]
void main(uint3 vThreadID : SV_DispatchThreadID) {

    if (vThreadID.x >= (uint)VERTEX_COUNT) return;

    t0_t pos   = t0[vThreadID.x];
    t1_t blend = t1[vThreadID.x];

    float4 pose_0 = (
        + blend.weight.x * t2[blend.index.x][0].xyzw
        + blend.weight.y * t2[blend.index.y][0].xyzw
        + blend.weight.z * t2[blend.index.z][0].xyzw
        + blend.weight.w * t2[blend.index.w][0].xyzw
    );

    float4 pose_1 = (
        + blend.weight.x * t2[blend.index.x][1].xyzw
        + blend.weight.y * t2[blend.index.y][1].xyzw
        + blend.weight.z * t2[blend.index.z][1].xyzw
        + blend.weight.w * t2[blend.index.w][1].xyzw
    );

    float4 pose_2 = (
        + blend.weight.x * t2[blend.index.x][2].xyzw
        + blend.weight.y * t2[blend.index.y][2].xyzw
        + blend.weight.z * t2[blend.index.z][2].xyzw
        + blend.weight.w * t2[blend.index.w][2].xyzw
    );

    float4x3 mat_43 = {
        pose_0.x, pose_1.x, pose_2.x,
        pose_0.y, pose_1.y, pose_2.y,
        pose_0.z, pose_1.z, pose_2.z,
        pose_0.w, pose_1.w, pose_2.w
    };

    float3x3 mat_33 = {
        mat_43[0],
        mat_43[1],
        mat_43[2]
    };

    float4 _position, _normal, _tangent;
    _position.xyz = mul(float4(pos.position, 1),   mat_43);
    _normal.xyz   = normalize(mul(pos.normal.xyz,  mat_33));
    _tangent.xyz  = normalize(mul(pos.tangent.xyz, mat_33));
    _tangent.w = pos.tangent.w;

    // This seems like the most stable way to write outputs across GPU brands
    uint address = vThreadID.x*40;
    output.Store3(address+00, asuint(_position.xyz));
    output.Store3(address+12, asuint(_normal.xyz));
    output.Store4(address+24, asuint(_tangent.xyzw));
    return;
}
"""Writes arena_bosstest.vmf. Units are Hammer units, the floor is z = 0."""
import sys
FLOOR, WALL, GREY, BLACK, SKY, BLOCK = "BOSSTEST/GREY", "BOSSTEST/WALL", "BOSSTEST/GREY", "BOSSTEST/BLACK", "TOOLS/TOOLSSKYBOX", "BOSSTEST/BLOCK"
TRIGGER = "TOOLS/TOOLSTRIGGER"
nid = 1
def new():
    global nid
    nid += 1
    return nid
def sub(a, b): return [a[i] - b[i] for i in range(3)]
def cross(a, b): return [a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2], a[0]*b[1]-a[1]*b[0]]
def dot(a, b): return sum(x*y for x, y in zip(a, b))
def solid(faces, center):
    """faces: (three points, material). Points are ordered so each face looks outwards."""
    s = ['\tsolid\n\t{\n\t\t"id" "%d"' % new()]
    for (a, b, c), mat in faces:
        n = cross(sub(a, b), sub(c, b))
        if dot(n, sub(b, center)) < 0:
            a, c = c, a
        ax = max(range(3), key=lambda i: abs(n[i]))
        u = "[0 1 0 0] 0.25" if ax == 0 else "[1 0 0 0] 0.25"
        v = "[0 -1 0 0] 0.25" if ax == 2 else "[0 0 -1 0] 0.25"
        s.append('\t\tside\n\t\t{\n\t\t\t"id" "%d"\n\t\t\t"plane" "%s"\n\t\t\t"material" "%s"\n\t\t\t"uaxis" "%s"\n\t\t\t"vaxis" "%s"\n\t\t\t"rotation" "0"\n\t\t\t"lightmapscale" "32"\n\t\t\t"smoothing_groups" "0"\n\t\t}'
                 % (new(), " ".join("(%g %g %g)" % tuple(p) for p in (a, b, c)), mat, u, v))
    return "\n".join(s) + "\n\t}"
def box(x1, y1, z1, x2, y2, z2, mat, top=None):
    f = [([(x1,y1,z2),(x2,y1,z2),(x2,y2,z2)], top or mat), ([(x1,y1,z1),(x2,y1,z1),(x2,y2,z1)], mat),
         ([(x1,y1,z1),(x1,y2,z1),(x1,y2,z2)], mat), ([(x2,y1,z1),(x2,y2,z1),(x2,y2,z2)], mat),
         ([(x1,y1,z1),(x2,y1,z1),(x2,y1,z2)], mat), ([(x1,y2,z1),(x2,y2,z1),(x2,y2,z2)], mat)]
    return solid(f, ((x1+x2)/2, (y1+y2)/2, (z1+z2)/2))
def ramp(x1, y1, x2, y2, h, mat):
    """Rises from z = 0 at x1 to z = h at x2."""
    f = [([(x1,y1,0),(x2,y1,h),(x2,y2,h)], mat), ([(x1,y1,0),(x2,y1,0),(x2,y2,0)], mat),
         ([(x2,y1,0),(x2,y2,0),(x2,y2,h)], mat), ([(x1,y1,0),(x2,y1,0),(x2,y1,h)], mat),
         ([(x1,y2,0),(x2,y2,0),(x2,y2,h)], mat)]
    return solid(f, (x1+(x2-x1)*.67, (y1+y2)/2, h*.33))
def room(cx, cy, half, h, floor, wall, ceil):
    a, b, c, d, t = cx-half, cy-half, cx+half, cy+half, 16
    return [box(a-t,b-t,-t,c+t,d+t,0,floor), box(a-t,b-t,h,c+t,d+t,h+t,ceil),
            box(a-t,b-t,0,a,d+t,h,wall), box(c,b-t,0,c+t,d+t,h,wall),
            box(a,b-t,0,c,b,h,wall), box(a,d,0,c,d+t,h,wall)]
world, ents = [], []
def ent(classname, origin=None, solids=(), out=(), **kv):
    s = ['entity\n{\n\t"id" "%d"\n\t"classname" "%s"' % (new(), classname)]
    if origin: s.append('\t"origin" "%g %g %g"' % origin)
    s += ['\t"%s" "%s"' % (k, v) for k, v in kv.items()]
    if out: s.append("\tconnections\n\t{\n" + "\n".join('\t\t"%s" "%s"' % o for o in out) + "\n\t}")
    ents.append("\n".join(s + list(solids)) + "\n}")

# Arena: flat and open under the sky in the south, obstacles in the north.
WATER = "WATER/WATER_WELL"
H = 2048
world += room(0, 0, H, 1536, FLOOR, WALL, SKY)[1:]
# Floor with a hole for the pool, which is 192 deep.
px1, py1, px2, py2 = -1800, 1100, -1288, 1612
world += [box(-H-16, -H-16, -16, H+16, py1, 0, FLOOR), box(-H-16, py2, -16, H+16, H+16, 0, FLOOR),
          box(-H-16, py1, -16, px1, py2, 0, FLOOR), box(px2, py1, -16, H+16, py2, 0, FLOOR),
          box(px1-16, py1-16, -208, px2+16, py2+16, -192, FLOOR),
          box(px1-16, py1-16, -192, px1, py2+16, -16, WALL), box(px2, py1-16, -192, px2+16, py2+16, -16, WALL),
          box(px1, py1-16, -192, px2, py1, -16, WALL), box(px1, py2, -192, px2, py2+16, -16, WALL),
          box(px1, py1, -192, px2, py2, -24, "TOOLS/TOOLSNODRAW", WATER)]
for x, h in ((-1000, 64), (-680, 128), (-360, 256), (-40, 512)):
    world.append(box(x, 1500, 0, x+256, 1532, h, BLOCK))
world.append(box(1408, 1408, 0, 1920, 1920, 384, BLOCK, FLOOR))      # tower
world.append(ramp(640, 1664, 1408, 1920, 384, BLOCK))                # ramp up to it
world += [box(1408, 1000, 0, 1424, 1192, 96, BLOCK), box(1904, 1000, 0, 1920, 1192, 96, BLOCK),
          box(1408, 1000, 96, 1920, 1192, 112, BLOCK)]               # low tunnel, 96 high
# Closed room, 512 wide and 256 high, with one doorway in the south.
world += [box(1392, 200, 0, 1408, 744, 256, BLOCK), box(1920, 200, 0, 1936, 744, 256, BLOCK),
          box(1408, 728, 0, 1920, 744, 256, BLOCK), box(1392, 200, 256, 1936, 744, 272, BLOCK),
          box(1408, 200, 0, 1600, 216, 256, BLOCK), box(1728, 200, 0, 1920, 216, 256, BLOCK),
          box(1600, 200, 160, 1728, 216, 256, BLOCK)]
ent("light", (1664, 480, 200), _light="255 255 255 200", _lightHDR="-1 -1 -1 1", _lightscaleHDR=1)

# Distances are measured from boss_spot_01, straight north.
BX, BY = 0, -1700
for i in range(1, 21):
    d = 100 * i
    w = 512 if d % 500 == 0 else 192
    ent("func_illusionary", None, [box(BX-w, BY+d-2, 0, BX+w, BY+d+2, 1, BLACK)], disableshadows=1)
    ent("info_target", (BX, BY+d, 1), targetname="range_%04d" % d, angles="0 270 0")
for i in range(32):
    ent("info_player_teamspawn", (BX-448 + 128*(i % 8), BY+300+200*(i//8), 8), TeamNum=2, angles="0 270 0", StartDisabled=0, targetname="bot_spot_%02d" % (i+1))
order = [0, 1, -1, 2, -2, 3, -3, 4, -4, 5, -5, 6, -6, 7, -7, 8]
for i, k in enumerate(order):
    ent("info_player_teamspawn", (BX+128*k, BY, 8), TeamNum=3, angles="0 90 0", StartDisabled=0, targetname="boss_spot_%02d" % (i+1))
for n, o, yaw in (("open", (0, -500, 1), 90), ("wall", (88, 1430, 1), 90), ("climb", (88, 1400, 1), 90),
                  ("ledge", (1470, 1470, 385), 225), ("tunnel", (1664, 1096, 1), 0), ("pool", (-1544, 1356, -180), 90),
                  ("closed_room", (1664, 480, 1), 270), ("point", (0, 700, 17), 270)):
    ent("info_target", o, targetname="spot_" + n, angles="0 %d 0" % yaw)
for i, (o, a) in enumerate((((0, -2000, 300), "20 90 0"), ((-2000, -900, 500), "25 0 0"), ((0, 2000, 900), "30 270 0"))):
    ent("info_observer_point", o, angles=a, TeamNum=0, StartDisabled=0, fov=0, defaultwelcome=int(i == 0))
ent("light_environment", (0, 0, 1400), angles="0 60 0", pitch=-85, _light="255 250 240 300", _ambient="220 230 255 200", _lightHDR="-1 -1 -1 1", _ambientHDR="-1 -1 -1 1", _lightscaleHDR=1, _AmbientScaleHDR=1, SunSpreadAngle=5)
ent("env_cubemap", (0, -500, 80))

# Arena logic. FF2 Rewrite needs tf_logic_arena and uses the point for its dome.
P = (0, 700, 0)
kv = dict(targetname="cap", point_index=0, point_group=0, point_default_owner=0, point_start_locked=1, point_printname="the test point", point_warn_on_cap=0, random_owner_on_restart=0, spawnflags=4, angles="0 0 0")
for t, icon, body in ((0, "neutral", 3), (2, "red", 1), (3, "blu", 1)):
    kv["team_icon_%d" % t] = "sprites/obj_icons/icon_obj_" + icon
    kv["team_model_%d" % t] = "models/effects/cappoint_hologram.mdl"
    kv["team_bodygroup_%d" % t] = body
ent("team_control_point", P, **kv)
ent("prop_dynamic", P, model="models/props_gameplay/cap_point_base.mdl", targetname="cap_model", solid=6, skin=0, angles="0 0 0")
ent("trigger_capture_area", (0, 700, 64), [box(-128, 572, 1, 128, 828, 128, TRIGGER)], area_cap_point="cap", area_time_to_cap=5, team_cancap_2=1, team_cancap_3=1, team_numcap_2=1, team_numcap_3=1, team_startcap_2=1, team_startcap_3=1, team_spawn_2=0, team_spawn_3=0, StartDisabled=0)
ent("team_control_point_master", (0, 700, 200), targetname="cap_master", cpm_restrict_team_cap_win=0, custom_position_x=-1, custom_position_y=-1, score_style=0, team_base_icon_2="sprites/obj_icons/icon_base_red", team_base_icon_3="sprites/obj_icons/icon_base_blu")
ent("tf_logic_arena", (32, 700, 200), targetname="arena", CapEnableDelay=60)
ent("tf_gamerules", (64, 700, 200), targetname="tf_gamerules")
ent("env_tonemap_controller", (96, 700, 200), targetname="tonemap")
ent("logic_auto", (128, 700, 200), out=[("OnMapSpawn", "tonemap,SetAutoExposureMin,1,0,-1"), ("OnMapSpawn", "tonemap,SetAutoExposureMax,1,0,-1"), ("OnMapSpawn", "tonemap,SetBloomScale,0,0,-1")], spawnflags=0)
ent("logic_script", (160, 700, 200), targetname="bosstest", vscripts="bosstest.nut")

# Camera rooms: one evenly lit, one dark, with the same cameras.
CAMS = {"front": (160, 0, 60), "side": (0, 160, 60), "back": (-160, 0, 60), "face": (55, 0, 72), "giant": (420, 0, 120)}
YAW = {"front": 180, "side": 270, "back": 0, "face": 180, "giant": 180}
table = []
for pre, cx, mat, light in (("", -1024, GREY, "255 255 255 90"), ("dark_", 1024, BLACK, "255 255 255 15")):
    cy = 4096
    world += room(cx, cy, 640, 640, mat, mat, mat)
    ent("info_target", (cx, cy, 1), targetname=pre + "cam_target_boss", angles="0 0 0")
    table.append((pre + "cam_target_boss", cx, cy, 1, 0, 0))
    for n, (x, y, z) in CAMS.items():
        pitch = 8 if n == "giant" else 0
        ent("info_target", (cx+x, cy+y, z), targetname=pre + "cam_" + n, angles="%d %d 0" % (pitch, YAW[n]))
        table.append((pre + "cam_" + n, cx+x, cy+y, z, pitch, YAW[n]))
    for x in (-480, 480):
        for y in (-480, 480):
            for z in (120, 520):
                ent("light", (cx+x, cy+y, z), _light=light, _lightHDR="-1 -1 -1 1", _lightscaleHDR=1, _constant_attn=1, _linear_attn=0, _quadratic_attn=0)
    ent("env_cubemap", (cx, cy, 72))
open("arena_bosstest.vmf", "w", newline="\n").write(
    'versioninfo\n{\n\t"editorversion" "400"\n\t"mapversion" "1"\n\t"formatversion" "100"\n\t"prefab" "0"\n}\nworld\n{\n\t"id" "1"\n\t"mapversion" "1"\n\t"classname" "worldspawn"\n\t"skyname" "sky_day01_01"\n\t"maxpropscreenwidth" "-1"\n\t"detailvbsp" "detail.vbsp"\n\t"detailmaterial" "detail/detailsprites"\n'
    + "\n".join(world) + "\n}\n" + "\n".join(ents) + "\n")
open("cameras.txt", "w", newline="\n").write("name x y z pitch yaw\n" + "".join("%s %g %g %g %g %g\n" % r for r in table))

# Plain textures for the camera rooms, with the reflectivity vrad needs for its bounces.
import os, struct
os.makedirs("content/materials/bosstest", exist_ok=True)
for name, v in (("grey", 118), ("black", 8), ("wall", 165), ("block", 75)):
    r = (v / 255) ** 2.2
    h = struct.pack("<4s3I2HI2H4x3f4xfIBiBBH", b"VTF\0", 7, 2, 80, 16, 16, 0x300, 1, 0, r, r, r, 1.0, 3, 1, -1, 0, 0, 1)
    open("content/materials/bosstest/%s.vtf" % name, "wb").write(h.ljust(80, b"\0") + bytes([v]) * 768)
    open("content/materials/bosstest/%s.vmt" % name, "w", newline="\n").write('"LightmappedGeneric"\n{\n\t"$basetexture" "bosstest/%s"\n\t"$surfaceprop" "concrete"\n}\n' % name)

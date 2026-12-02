lightmap textures set to lossless: 139
ANIM Injured_Idle scale ratio 1.0 bones 33
  rest check Hips godot (0.0, 0.003482, 0.000346) (0.707107, 0, 0, 0.707107) | unreal (0.0, 0.003482, 0.000346) (-0.707107, 0, 0, -0.707107)
ANIM Dead2 scale ratio 1.0 bones 41
  rest check Hips godot (-0.000028, 0.106019, -0.013043) (0.707107, 0, 0, 0.707107) | unreal (-0.000028, 0.106019, -0.013043) (-0.707107, 0, 0, -0.707107)
ANIM Dual_Weapon_Combo scale ratio 1.0 bones 57
  rest check Hips godot (-0.000009, 0.029201, -0.000086) (0.707107, 0, 0, 0.707107) | unreal (-0.000009, 0.029201, -0.000086) (-0.707107, 0, 0, -0.707107)
LANDSCAPE: material Sand texture res://assets/tex/SpongeMassacre/Content/Materials/Sand/TexturesCom_DesertSand2_3x3_512_albedo.png
LANDSCAPE: res://assets/meshes/SpongeMassacre/Content/FirstPersonBP/Maps/FirstPersonExampleMap/PersistentLevel/Landscape_0.glb aabb [P: (0.0, 0.0, 0.0), S: (5.04, 0.001562, 5.04)] scale 100.0 -> world [P: (-252.0, 1.0, -252.0), S: (504.0, 0.15625, 504.0)]
BSP: 5872 triangles in 118 materials, 41 triangles turned to face their normal
LIGHTS: { "static_skipped": 0, "omni": 37, "spot": 12, "sun": 1, "median_cd": 3.0, "mobility": { "default": 50 } }
DECALS: 7
MATERIALS: { "tex": 979, "col": 34, "kept": 0, "none": 4 }
LIGHTMAPS: { "lit": 881, "no_uv2": 0, "no_tex": 0, "materials": 808, "median": 0.00003872453369, "gain": 1.0, "samples": 808 } tiled materials: 1
ANIMATIONS: { "characters": 17, "tracks": 804, "missing_bones": 0 }
LEVEL BUILT: placed 823 meshes, 871 actors, 786 collision shapes, 50 lights, missing 0 files
ERROR: Pages in use exist at exit in PagedAllocator: N20RasterizerSceneDummy21GeometryInstanceDummyE
ERROR: 383 resources still in use at exit (run with --verbose for details).
ERROR: 913 RID allocations of type 'P11GodotBody3D' were leaked at exit.
ERROR: 913 RID allocations of type 'P12GodotShape3D' were leaked at exit.
ERROR: 936 RID allocations of type 'N13RendererDummy15MaterialStorage13DummyMaterialE' were leaked at exit.
-rw-r--r-- 1 runner runner 122478553 Dec  2 15:43 game/level.tscn
trimmed 1040 unused files (706 MB); kept 159 referenced assets
3.1M	game/assets/anims
584K	game/assets/fonts
39M	game/assets/meshes
16M	game/assets/sounds
41M	game/assets/tex
117M	game/level.tscn
### menu
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT menu
   at: cleanup (core/object/object.cpp:2536)
   at: clear (core/io/resource.cpp:822)
### start
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT start t=7.3 pos=(-115.2746, 1.960854, 11.97861) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=54.8 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=84.7 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT start-walk t=8.2 pos=(-115.2746, 1.960854, 11.97861) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=54.8 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=84.7 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT start-inside t=14.2 pos=(-115.2746, 1.960854, 11.97861) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=54.8 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=84.7 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
### ref3
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT ref3 t=4.3 pos=(-77.5, 1.96, 88.0) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=48.9 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=33.8 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT ref3b t=4.8 pos=(-77.5, 1.96, 88.0) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=48.9 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=33.8 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
### top-kitchen
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT top-kitchen t=4.2 pos=(-5.369886, 1.960078, 1.816315) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=132.9 health=100 dead=false 1 meshes visible=true aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=141.3 health=100 dead=false 1 meshes visible=true aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
   at: cleanup (core/object/object.cpp:2536)
   at: clear (core/io/resource.cpp:822)
### jumpscare
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT js-seen t=4.4 pos=(-122.2686, 1.960943, 69.53661) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=3.2 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=29.6 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT js-close t=5.2 pos=(-122.2686, 1.960943, 69.53661) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=3.2 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=29.6 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT js-after t=7.2 pos=(-122.2686, 1.960943, 69.53661) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=3.2 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=29.6 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
   at: cleanup (core/object/object.cpp:2536)
   at: clear (core/io/resource.cpp:822)
### lm-inside
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
LMDEBUG materials: { "ShaderMaterial:res://shaders/lightmapped.gdshader": 915, "StandardMaterial3D": 104, "null": 7, "material_override": 7 }
LMDEBUG StaticMeshComponent0 sb=(0.060547, 0.121094, 0.000977, 0.376953) s0=(1.20782, 0.468417, 0.981902, 1.055696) a0=(1.016492, 0.456435, 0.535947, -5.459872) s1=(0.559442, 0.621641, 0.691422, 0.0) a1=(-0.229997, -0.311269, -0.322918, 0.282095) img=1024x1024 5 top=(0.5373, 0.9294, 0.6314, 0.8431) bottom=(0.7961, 0.3961, 0.7647, 0.9412)
LMDEBUG StaticMeshComponent0 sb=(0.060547, 0.121094, 0.063477, 0.251953) s0=(1.325962, 0.259168, 2.572921, 0.990448) a0=(0.122755, 0.795912, 0.748471, -5.453665) s1=(0.723486, 0.710915, 0.600975, 0.0) a1=(-0.373407, -0.366379, -0.237034, 0.282095) img=1024x1024 5 top=(0.9686, 0.4431, 0.2235, 0.7843) bottom=(0.0941, 0.4275, 0.3882, 0.5765)
LMDEBUG StaticMeshComponent0 sb=(0.060547, 0.121094, 0.063477, 0.376953) s0=(1.263477, 0.279042, 2.019111, 1.306508) a0=(0.400898, 0.75662, 0.486479, -5.465958) s1=(0.610708, 0.607475, 0.653833, 0.0) a1=(-0.251704, -0.275935, -0.276159, 0.282095) img=1024x1024 5 top=(0.9686, 0.2706, 0.2588, 0.6667) bottom=(1.0, 0.2706, 0.3529, 0.9294)
LMDEBUG StaticMeshComponent0 sb=(0.060547, 0.121094, 0.125977, 0.251953) s0=(1.526678, 0.49996, 1.58409, 2.098295) a0=(0.0, 0.811006, 0.475272, -5.75) s1=(0.553646, 0.726229, 0.632043, 0.0) a1=(-0.234725, -0.35959, -0.279284, 0.282095) img=1024x1024 5 top=(0.9255, 0.2667, 0.6, 0.0) bottom=(0.298, 0.6941, 0.2157, 0.502)
SHOT lm-inside t=4.2 pos=(-115.6772, 1.960831, 12.34078) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=54.4 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=84.4 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
   at: cleanup (core/object/object.cpp:2536)
   at: clear (core/io/resource.cpp:822)
### story
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT story
### tour-house1
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT tour points: 40
SHOT houseA_000 at (-118.2861, 1.960831, 12.3087) yaw 0
SHOT houseA_001 at (-118.2861, 1.960831, 12.3087) yaw 90
SHOT houseA_002 at (-118.2861, 1.960831, 12.3087) yaw 180
SHOT houseA_003 at (-118.2861, 1.960831, 12.3087) yaw 270
SHOT houseA_004 at (-117.7726, 1.960831, 13.73857) yaw 0
SHOT houseA_005 at (-117.7726, 1.960831, 13.73857) yaw 90
SHOT houseA_006 at (-117.7726, 1.960831, 13.73857) yaw 180
SHOT houseA_007 at (-117.7726, 1.960831, 13.73857) yaw 270
SHOT houseA_008 at (-126.4435, 1.960831, 15.51161) yaw 0
SHOT houseA_009 at (-126.4435, 1.960831, 15.51161) yaw 90
SHOT houseA_010 at (-126.4435, 1.960831, 15.51161) yaw 180
SHOT houseA_011 at (-126.4435, 1.960831, 15.51161) yaw 270
SHOT houseA_012 at (-126.4435, 1.960831, 11.61656) yaw 0
SHOT houseA_013 at (-126.4435, 1.960831, 11.61656) yaw 90
SHOT houseA_014 at (-126.4435, 1.960831, 11.61656) yaw 180
SHOT houseA_015 at (-126.4435, 1.960831, 11.61656) yaw 270
SHOT houseA_016 at (-121.4501, 1.960831, 23.23847) yaw 0
SHOT houseA_017 at (-121.4501, 1.960831, 23.23847) yaw 90
SHOT houseA_018 at (-121.4501, 1.960831, 23.23847) yaw 180
SHOT houseA_019 at (-121.4501, 1.960831, 23.23847) yaw 270
SHOT houseA_020 at (-90.39696, 1.960831, 20.9031) yaw 0
SHOT houseA_021 at (-90.39696, 1.960831, 20.9031) yaw 90
SHOT houseA_022 at (-90.39696, 1.960831, 20.9031) yaw 180
SHOT houseA_023 at (-90.39696, 1.960831, 20.9031) yaw 270
SHOT houseA_024 at (-95.69367, 1.960831, 20.9031) yaw 0
SHOT houseA_025 at (-95.69367, 1.960831, 20.9031) yaw 90
SHOT houseA_026 at (-95.69367, 1.960831, 20.9031) yaw 180
SHOT houseA_027 at (-95.69367, 1.960831, 20.9031) yaw 270
SHOT houseA_028 at (-80.09732, 1.960831, 8.640952) yaw 0
SHOT houseA_029 at (-80.09732, 1.960831, 8.640952) yaw 90
SHOT houseA_030 at (-80.09732, 1.960831, 8.640952) yaw 180
SHOT houseA_031 at (-80.09732, 1.960831, 8.640952) yaw 270
SHOT houseA_032 at (-72.86558, 1.960831, 2.033627) yaw 0
### ref3w
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT ref3w t=4.4 pos=(-77.5, 1.96, 88.0) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=48.9 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=33.8 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
### inside
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT inside t=4.4 pos=(-115.6772, 1.960831, 12.34078) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=54.4 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=84.4 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT inside-b t=4.9 pos=(-115.6772, 1.960831, 12.34078) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=54.4 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=84.4 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
### secretdoor
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT door-before t=4.4 pos=(-124.2414, 1.960942, 8.757818) patties=7 key=false door_open=true locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=57.8 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=88.9 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT door-open t=7.3 pos=(-124.2414, 1.960942, 8.757818) patties=7 key=false door_open=true locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=57.8 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=88.9 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
### lm-patty
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
LMDEBUG materials: { "ShaderMaterial:res://shaders/lightmapped.gdshader": 915, "StandardMaterial3D": 104, "null": 7, "material_override": 7 }
LMDEBUG StaticMeshComponent0 sb=(0.060547, 0.121094, 0.438477, 0.626953) s0=(0.00001, 0.00001, 0.00001, 0.00001) a0=(1.0, 1.0, 1.0, -5.75) s1=(0.00001, 0.00001, 0.00001, 0.0) a1=(0.0, 0.0, 0.0, 0.282095) img=1024x1024 5 top=(0.0, 0.0, 0.0, 0.0) bottom=(0.0, 0.0, 0.0, 0.502)
LMDEBUG StaticMeshComponent0 sb=(0.060547, 0.121094, 0.000977, 0.001953) s0=(0.00001, 0.00001, 0.00001, 0.00001) a0=(1.0, 1.0, 1.0, -5.75) s1=(0.00001, 0.00001, 0.00001, 0.0) a1=(0.0, 0.0, 0.0, 0.282095) img=1024x1024 5 top=(0.0, 0.0, 0.0, 0.0) bottom=(0.0, 0.0, 0.0, 0.502)
LMDEBUG StaticMeshComponent0 sb=(0.060547, 0.121094, 0.625977, 0.876953) s0=(0.00001, 0.00001, 0.00001, 0.00001) a0=(1.0, 1.0, 1.0, -5.75) s1=(0.00001, 0.00001, 0.00001, 0.0) a1=(0.0, 0.0, 0.0, 0.282095) img=1024x1024 5 top=(0.0, 0.0, 0.0, 0.0) bottom=(0.0, 0.0, 0.0, 0.502)
LMDEBUG StaticMeshComponent0 sb=(0.060547, 0.121094, 0.500977, 0.376953) s0=(0.00001, 0.00001, 0.00001, 0.00001) a0=(1.0, 1.0, 1.0, -5.75) s1=(0.00001, 0.00001, 0.00001, 0.0) a1=(0.0, 0.0, 0.0, 0.282095) img=1024x1024 5 top=(0.0, 0.0, 0.0, 0.0) bottom=(0.0, 0.0, 0.0, 0.502)
SHOT lm-patty t=4.6 pos=(-79.96349, 1.959236, 9.427202) patties=1 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=70.5 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=92.2 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
   at: cleanup (core/object/object.cpp:2536)
   at: clear (core/io/resource.cpp:822)
### controls
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT controls
### tour-house2
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT tour points: 24
SHOT houseB_000 at (-116.3385, 1.960831, 64.27329) yaw 0
SHOT houseB_001 at (-116.3385, 1.960831, 64.27329) yaw 90
SHOT houseB_002 at (-116.3385, 1.960831, 64.27329) yaw 180
SHOT houseB_003 at (-116.3385, 1.960831, 64.27329) yaw 270
SHOT houseB_004 at (-121.4501, 1.960831, 37.07195) yaw 0
SHOT houseB_005 at (-121.4501, 1.960831, 37.07195) yaw 90
SHOT houseB_006 at (-121.4501, 1.960831, 37.07195) yaw 180
SHOT houseB_007 at (-121.4501, 1.960831, 37.07195) yaw 270
SHOT houseB_008 at (-121.4501, 1.960831, 44.856) yaw 0
SHOT houseB_009 at (-121.4501, 1.960831, 44.856) yaw 90
SHOT houseB_010 at (-121.4501, 1.960831, 44.856) yaw 180
SHOT houseB_011 at (-121.4501, 1.960831, 44.856) yaw 270
SHOT houseB_012 at (-114.6353, 1.960831, 60.09607) yaw 0
SHOT houseB_013 at (-114.6353, 1.960831, 60.09607) yaw 90
SHOT houseB_014 at (-114.6353, 1.960831, 60.09607) yaw 180
SHOT houseB_015 at (-114.6353, 1.960831, 60.09607) yaw 270
SHOT houseB_016 at (-121.3761, 1.960831, 42.87918) yaw 0
SHOT houseB_017 at (-121.3761, 1.960831, 42.87918) yaw 90
SHOT houseB_018 at (-121.3761, 1.960831, 42.87918) yaw 180
SHOT houseB_019 at (-121.3761, 1.960831, 42.87918) yaw 270
SHOT houseB_020 at (-121.4512, 1.960831, 64.98073) yaw 0
SHOT houseB_021 at (-121.4512, 1.960831, 64.98073) yaw 90
SHOT houseB_022 at (-121.4512, 1.960831, 64.98073) yaw 180
SHOT houseB_023 at (-121.4512, 1.960831, 64.98073) yaw 270
   at: cleanup (core/object/object.cpp:2536)
   at: clear (core/io/resource.cpp:822)
### gun
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT gun t=3.7 pos=(-115.6772, 1.960831, 12.34078) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=54.4 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=84.4 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
   at: cleanup (core/object/object.cpp:2536)
   at: clear (core/io/resource.cpp:822)
### patty
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT patty-before t=5.4 pos=(-79.96349, 1.959236, 9.427202) patties=1 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=70.5 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=92.2 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT patty-after t=5.7 pos=(-79.96349, 1.959236, 9.427202) patties=1 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=70.5 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=92.2 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
### endroom
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT endroom t=4.6 pos=(-127.0, 1.96, 7.0) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=59.7 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=91.1 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
### kitchen
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT kitchen-door t=5.4 pos=(-123.9582, 1.960112, 13.99954) patties=7 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=52.5 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=83.7 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
   at: cleanup (core/object/object.cpp:2536)
   at: clear (core/io/resource.cpp:822)
### settings
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT settings
### tour-house3
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT tour points: 44
SHOT houseC_000 at (-122.8536, 1.960831, 77.90295) yaw 0
SHOT houseC_001 at (-122.8536, 1.960831, 77.90295) yaw 90
SHOT houseC_002 at (-122.8536, 1.960831, 77.90295) yaw 180
SHOT houseC_003 at (-122.8536, 1.960831, 77.90295) yaw 270
SHOT houseC_004 at (-116.4083, 1.960831, 81.91798) yaw 0
SHOT houseC_005 at (-116.4083, 1.960831, 81.91798) yaw 90
SHOT houseC_006 at (-116.4083, 1.960831, 81.91798) yaw 180
SHOT houseC_007 at (-116.4083, 1.960831, 81.91798) yaw 270
SHOT houseC_008 at (-124.3351, 1.960831, 81.91798) yaw 0
SHOT houseC_009 at (-124.3351, 1.960831, 81.91798) yaw 90
SHOT houseC_010 at (-124.3351, 1.960831, 81.91798) yaw 180
SHOT houseC_011 at (-124.3351, 1.960831, 81.91798) yaw 270
SHOT houseC_012 at (-127.7817, 1.960831, 86.3615) yaw 0
SHOT houseC_013 at (-127.7817, 1.960831, 86.3615) yaw 90
SHOT houseC_014 at (-127.7817, 1.960831, 86.3615) yaw 180
SHOT houseC_015 at (-127.7817, 1.960831, 86.3615) yaw 270
SHOT houseC_016 at (-110.5935, 1.960831, 85.49857) yaw 0
SHOT houseC_017 at (-110.5935, 1.960831, 85.49857) yaw 90
SHOT houseC_018 at (-110.5935, 1.960831, 85.49857) yaw 180
SHOT houseC_019 at (-110.5935, 1.960831, 85.49857) yaw 270
SHOT houseC_020 at (-124.8604, 1.960831, 92.0828) yaw 0
SHOT houseC_021 at (-124.8604, 1.960831, 92.0828) yaw 90
SHOT houseC_022 at (-124.8604, 1.960831, 92.0828) yaw 180
SHOT houseC_023 at (-124.8604, 1.960831, 92.0828) yaw 270
SHOT houseC_024 at (-117.7299, 1.960831, 91.25325) yaw 0
SHOT houseC_025 at (-117.7299, 1.960831, 91.25325) yaw 90
SHOT houseC_026 at (-117.7299, 1.960831, 91.25325) yaw 180
SHOT houseC_027 at (-117.7299, 1.960831, 91.25325) yaw 270
SHOT houseC_028 at (-128.1894, 1.960831, 88.70832) yaw 0
SHOT houseC_029 at (-128.1894, 1.960831, 88.70832) yaw 90
SHOT houseC_030 at (-128.1894, 1.960831, 88.70832) yaw 180
SHOT houseC_031 at (-128.1894, 1.960831, 88.70832) yaw 270
SHOT houseC_032 at (-72.59661, 1.960831, 87.20635) yaw 0
### jump
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT jump t=4.4 pos=(-115.6772, 1.960831, 12.34078) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=54.4 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=84.4 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT jump-after t=5.4 pos=(-115.6772, 1.960831, 12.34078) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=54.4 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=84.4 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
   at: cleanup (core/object/object.cpp:2536)
   at: clear (core/io/resource.cpp:822)
### spongebob
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT sb-seen t=4.6 pos=(-110.2, 1.960177, 99.5) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=34.9 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=3.0 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT sb-close t=5.3 pos=(-110.2, 1.960177, 99.5) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=34.9 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=3.0 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT sb-caught t=9.4 pos=(-110.2, 1.960177, 99.5) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=34.9 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=3.0 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
### characters
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
CHAR SkeletalMeshComponent0 vis=true pos=(-123.21, 1.000011, 72.70775) scale=(138.9248, 138.9248, 138.9248) meshes=1 aabb=[P: (-123.56, 1.010408, 71.67691), S: (0.803665, 2.116365, 2.061676)] skin=true hips=(-123.1619, 1.447827, 72.70775) playing=true
CHAR SkeletalMeshComponent0 vis=true pos=(-107.8309, 0.013628, 82.58426) scale=(11.13655, 11.13655, 11.13655) meshes=1 aabb=[P: (-108.3883, 0.015168, 81.19939), S: (1.119675, 2.627251, 2.771233)] skin=true hips=(-107.974, 1.194315, 82.55934) playing=true
CHAR SkeletalMeshComponent0 vis=true pos=(-110.0849, 0.999994, 123.1311) scale=(8.80689, 8.806891, 8.80689) meshes=1 aabb=[P: (-110.4659, 0.999835, 122.5799), S: (0.745674, 0.878382, 1.108162)] skin=true hips=(-110.0842, 1.172636, 123.1307) playing=true
CHAR SkeletalMeshComponent0 vis=true pos=(-74.17863, 0.453624, 91.89112) scale=(13.16548, 13.16548, 13.16548) meshes=1 aabb=[P: (-74.99498, 0.423246, 91.32679), S: (1.632706, 2.054915, 0.901886)] skin=true hips=(-74.17863, 1.107244, 91.78201) playing=true
CHAR SkeletalMeshComponent0 vis=true pos=(-95.86719, 1.09801, 20.76375) scale=(-19.32021, -19.32021, -19.32021) meshes=1 aabb=[P: (-97.23212, 1.098004, 19.86246), S: (3.108398, 2.17075, 2.848534)] skin=true hips=(-95.86719, 1.09801, 20.76375) playing=true
CHAR SkeletalMeshComponent0 vis=true pos=(-90.74154, 1.881304, 21.09976) scale=(99.57153, 99.57153, 99.57153) meshes=1 aabb=[P: (-90.92149, 1.881435, 21.01693), S: (0.354973, 0.51432, 0.180803)] skin=true hips=(-90.74496, 1.994829, 21.10192) playing=true
CHAR SkeletalMeshComponent0 vis=true pos=(-90.72092, 1.994784, 21.20444) scale=(99.57153, 99.57153, 99.57153) meshes=1 aabb=[P: (-90.80974, 2.040354, 20.86476), S: (0.07061, 0.023396, 0.092358)] skin=false
CHAR SkeletalMeshComponent0 vis=true pos=(-90.7188, 1.992843, 21.20407) scale=(103.215, 164.8209, 99.57153) meshes=1 aabb=[P: (-90.94395, 1.979541, 20.67256), S: (0.307213, 0.027299, 0.220951)] skin=false
CHAR SkeletalMeshComponent0 vis=true pos=(-90.72769, 2.009269, 21.16609) scale=(75.68203, 75.68203, 75.68203) meshes=1 aabb=[P: (-90.80117, 2.027243, 20.98013), S: (0.086876, 0.019611, 0.051226)] skin=false
CHAR SkeletalMeshComponent0 vis=true pos=(-128.9984, 1.570873, 2.665991) scale=(16.32227, 16.32227, 16.32227) meshes=1 aabb=[P: (-129.9497, 1.57058, 2.292864), S: (1.902359, 1.627951, 0.778279)] skin=true hips=(-128.9985, 1.834069, 2.66459) playing=true
CHAR SkeletalMeshComponent0 vis=false pos=(-126.7168, 0.714566, 3.544396) scale=(16.32227, 16.32227, 16.32227) meshes=1 aabb=[P: (-127.749, 0.714272, 2.838307), S: (2.053825, 1.627951, 1.381985)] skin=true hips=(-126.7162, 1.18383, 3.545662) playing=true
CHAR SkeletalMeshComponent0 vis=true pos=(-199.327, 0.99114, 55.03132) scale=(19.03776, 19.03776, 19.03776) meshes=1 aabb=[P: (-200.5242, 0.990797, 54.09962), S: (2.375473, 1.898788, 1.895565)] skin=true hips=(-199.3263, 1.515331, 55.02982) playing=true
CHAR SkeletalMeshComponent0 vis=true pos=(-7.022516, 1.0, 3.241548) scale=(10.51661, 10.51661, 10.51661) meshes=1 aabb=[P: (-7.677568, 0.998594, 2.497654), S: (1.348657, 1.970704, 1.458101)] skin=true hips=(-7.031282, 1.602485, 3.250235) playing=true
CHAR SkeletalMeshComponent0 vis=true pos=(-5.736786, 0.999863, -4.269543) scale=(10.51661, 10.51661, 10.51661) meshes=1 aabb=[P: (-6.450994, 0.998457, -4.924593), S: (1.458102, 1.970704, 1.348655)] skin=true hips=(-5.745473, 1.64756, -4.278308) playing=true
CHAR SkeletalMeshComponent0 vis=true pos=(-3.357143, 0.99999, -2.920331) scale=(10.51661, 10.51661, 10.51661) meshes=1 aabb=[P: (-4.115206, 0.998585, -3.464179), S: (1.535799, 1.970704, 1.132199)] skin=true hips=(-3.363498, 1.290336, -2.93091) playing=true
CHAR SkeletalMeshComponent0 vis=true pos=(-3.004886, 0.998646, 1.985486) scale=(10.51661, 10.51661, 10.51661) meshes=1 aabb=[P: (-3.593179, 0.997241, 1.214953), S: (1.219205, 1.970704, 1.517585)] skin=true hips=(-3.014871, 1.615351, 1.992739) playing=true
CHAR SkeletalMeshComponent0 vis=true pos=(-192.1764, 0.999998, 145.4538) scale=(19.158, 19.158, 19.158) meshes=1 aabb=[P: (-193.2926, 0.999653, 144.9782), S: (2.232864, 1.91078, 0.913498)] skin=true hips=(-192.1762, 1.527499, 145.4554) playing=true
CHAR SpongeBob vis=true pos=(-90.59888, 0.999994, 22.12529) scale=(21.79137, 21.79137, 21.79137) meshes=1 aabb=[P: (-91.86858, 0.999601, 21.58438), S: (2.539787, 2.173428, 1.039064)] skin=true hips=(-90.59869, 1.600003, 22.12716) playing=true
CHAR Mesh2P vis=false pos=(-5.395755, 1.077678, 1.793768) scale=(1.0, 1.0, 1.0) meshes=1 aabb=[P: (-5.941356, 1.970374, 1.221349), S: (1.162373, 0.707292, 1.314036)] skin=false
CHAR FP_Gun vis=false pos=(-5.297336, 1.912024, 1.850877) scale=(1.0, 1.0, 1.0) meshes=1 aabb=[P: (-5.544647, 1.709368, 1.576686), S: (0.674662, 0.4513, 0.764524)] skin=false
CHAR VR_Gun vis=false pos=(-5.369886, 2.048465, 1.816315) scale=(1.0, 1.0, 1.0) meshes=1 aabb=[P: (-5.64667, 1.899094, 1.46735), S: (0.7922, 0.371681, 0.560156)] skin=false
SHOT chars-a t=4.5 pos=(-2.490908, 1.960167, 4.310164) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=134.2 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=141.8 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT chars-b t=5.5 pos=(-2.490908, 1.960167, 4.310164) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=134.2 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=141.8 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
### ending1
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT ending1
### tour-house4
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT tour points: 4
SHOT houseD_000 at (-111.4113, 1.960831, 123.1491) yaw 0
SHOT houseD_001 at (-111.4113, 1.960831, 123.1491) yaw 90
SHOT houseD_002 at (-111.4113, 1.960831, 123.1491) yaw 180
SHOT houseD_003 at (-111.4113, 1.960831, 123.1491) yaw 270
### top-outside
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT top-outside t=5.1 pos=(-5.369886, 1.960078, 1.816315) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=132.9 health=100 dead=false 1 meshes visible=true aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=141.3 health=100 dead=false 1 meshes visible=true aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
### spongebob-x
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT sbx-seen t=5.9 pos=(-106.7, 1.960177, 96.5) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=33.5 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-109.5086, 1.900841, 96.52251) sees=true killer=true dist=2.8 health=100 dead=false 1 meshes visible=true aabb=[P: (-109.9635, 0.973724, 95.36855), S: (0.947853, 1.944538, 2.279701)]
SHOT sbx-close t=9.1 pos=(-106.7, 1.960177, 96.5) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=33.5 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-108.842, 1.900841, 96.51716) sees=true killer=true dist=2.1 health=100 dead=false 1 meshes visible=true aabb=[P: (-109.2969, 0.973724, 95.3632), S: (0.947845, 1.944538, 2.279694)]
### patrick
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT patrick-a t=8.8 pos=(-122.7094, 1.960134, 75.81298) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=9.4 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=24.2 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT patrick-b t=9.9 pos=(-122.7094, 1.960134, 75.81298) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=9.4 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=24.2 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
   at: cleanup (core/object/object.cpp:2536)
   at: clear (core/io/resource.cpp:822)
### ending2
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT ending2
### tour-outside
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT tour points: 20
SHOT out_000 at (-10.0, 2.10407, -45.0) yaw 0
SHOT out_001 at (-10.0, 2.10407, -45.0) yaw 180
SHOT out_002 at (-10.0, 2.10407, -35.0) yaw 0
SHOT out_003 at (-10.0, 2.10407, -35.0) yaw 180
SHOT out_004 at (-10.0, 2.10407, -25.0) yaw 0
SHOT out_005 at (-10.0, 2.10407, -25.0) yaw 180
SHOT out_006 at (-10.0, 2.10407, -15.0) yaw 0
SHOT out_007 at (-10.0, 2.10407, -15.0) yaw 180
SHOT out_008 at (-10.0, 2.10407, -5.0) yaw 0
SHOT out_009 at (-10.0, 2.10407, -5.0) yaw 180
SHOT out_010 at (-10.0, 2.10407, 5.0) yaw 0
SHOT out_011 at (-10.0, 2.10407, 5.0) yaw 180
SHOT out_012 at (-10.0, 2.10407, 15.0) yaw 0
SHOT out_013 at (-10.0, 2.10407, 15.0) yaw 180
SHOT out_014 at (-10.0, 2.10407, 25.0) yaw 0
SHOT out_015 at (-10.0, 2.10407, 25.0) yaw 180
SHOT out_016 at (-10.0, 2.10407, 35.0) yaw 0
SHOT out_017 at (-10.0, 2.10407, 35.0) yaw 180
SHOT out_018 at (0.0, 1.974092, -35.0) yaw 0
SHOT out_019 at (0.0, 1.974092, -35.0) yaw 180
   at: cleanup (core/object/object.cpp:2536)
   at: clear (core/io/resource.cpp:822)
### top-house
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT top-house t=4.2 pos=(-5.369886, 1.960078, 1.816315) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=132.9 health=100 dead=false 1 meshes visible=true aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=141.3 health=100 dead=false 1 meshes visible=true aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
### shoot
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT shoot-1 t=4.6 pos=(-110.2, 1.960177, 99.5) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=34.9 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=3.0 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT shoot-2 t=6.4 pos=(-110.2, 1.960177, 99.5) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=34.9 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=3.0 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
### plankton
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:372)
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:97)
     at: initialize (servers/audio/audio_server.cpp:258)
SHOT gun axes: length 2 height 1 grip half 0, ext (1.078089, 4.545805, 7.099234)
SHOT gun: size (0.340174, 0.229351, 0.089083), scale 0.88
SHOT plankton-a t=4.5 pos=(-93.0, 1.960177, 25.0) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=50.3 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=73.6 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
SHOT plankton-b t=5.3 pos=(-93.0, 1.960177, 25.0) patties=0 key=false door_open=false locked=false
  AI AI_SpongeBoB_AI_2 at (-121.4512, 1.900554, 66.46654) sees=false killer=false dist=50.3 health=100 dead=false 1 meshes visible=false aabb=[P: (-122.4258, 0.973493, 66.05734), S: (1.921211, 1.644065, 0.786034)]
  AI AI_SpongeBoB_AI2_2 at (-110.1752, 1.900122, 96.52788) sees=false killer=true dist=73.6 health=100 dead=false 1 meshes visible=false aabb=[P: (-111.0046, 0.973006, 95.32134), S: (1.631943, 1.944538, 2.45211)]
   at: cleanup (core/object/object.cpp:2536)
   at: clear (core/io/resource.cpp:822)
chars-a.png
chars-b.png
controls.png
door-before.png
door-open.png
ending1.png
ending2.png
endroom.png
gun.png
houseA_000.png
houseA_001.png
houseA_002.png
houseA_003.png
houseA_004.png
houseA_005.png
houseA_006.png
houseA_007.png
houseA_008.png
houseA_009.png
houseA_010.png
houseA_011.png
houseA_012.png
houseA_013.png
houseA_014.png
houseA_015.png
houseA_016.png
houseA_017.png
houseA_018.png
houseA_019.png
houseA_020.png
houseA_021.png
houseA_022.png
houseA_023.png
houseA_024.png
houseA_025.png
houseA_026.png
houseA_027.png
houseA_028.png
houseA_029.png
houseA_030.png
houseA_031.png
houseA_032.png
houseA_033.png
houseA_034.png
houseA_035.png
houseA_036.png
houseA_037.png
houseA_038.png
houseA_039.png
houseB_000.png
houseB_001.png
houseB_002.png
houseB_003.png
houseB_004.png
houseB_005.png
houseB_006.png
houseB_007.png
houseB_008.png
houseB_009.png
houseB_010.png
houseB_011.png
houseB_012.png
houseB_013.png
houseB_014.png
houseB_015.png
houseB_016.png
houseB_017.png
houseB_018.png
houseB_019.png
houseB_020.png
houseB_021.png
houseB_022.png
houseB_023.png
houseC_000.png
houseC_001.png
houseC_002.png
houseC_003.png
houseC_004.png
houseC_005.png
houseC_006.png
houseC_007.png
houseC_008.png
houseC_009.png
houseC_010.png
houseC_011.png
houseC_012.png
houseC_013.png
houseC_014.png
houseC_015.png
houseC_016.png
houseC_017.png
houseC_018.png
houseC_019.png
houseC_020.png
houseC_021.png
houseC_022.png
houseC_023.png
houseC_024.png
houseC_025.png
houseC_026.png
houseC_027.png
houseC_028.png
houseC_029.png
houseC_030.png
houseC_031.png
houseC_032.png
houseC_033.png
houseC_034.png
houseC_035.png
houseC_036.png
houseC_037.png
houseC_038.png
houseC_039.png
houseC_040.png
houseC_041.png
houseC_042.png
houseC_043.png
houseD_000.png
houseD_001.png
houseD_002.png
houseD_003.png
inside-b.png
inside.png
js-after.png
js-close.png
js-seen.png
jump-after.png
jump.png
kitchen-door.png
lm-inside.png
lm-patty.png
menu.png
out_000.png
out_001.png
out_002.png
out_003.png
out_004.png
out_005.png
out_006.png
out_007.png
out_008.png
out_009.png
out_010.png
out_011.png
out_012.png
out_013.png
out_014.png
out_015.png
out_016.png
out_017.png
out_018.png
out_019.png
patrick-a.png
patrick-b.png
patty-after.png
patty-before.png
plankton-a.png
plankton-b.png
ref3.png
ref3b.png
ref3w.png
sb-caught.png
sb-close.png
sb-seen.png
sbx-close.png
sbx-seen.png
settings.png
shoot-1.png
shoot-2.png
start-inside.png
start-walk.png
start.png
story.png
top-house.png
top-kitchen.png
top-outside.png

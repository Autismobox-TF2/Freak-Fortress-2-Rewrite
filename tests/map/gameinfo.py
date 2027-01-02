"""Writes mod/gameinfo.txt, so the map tools read TF2's files but write nothing into its folder."""
import os, sys
T = sys.argv[1].replace("\\", "/")
s = open(T + "/tf/gameinfo.txt").read()
s = s[:s.index("SearchPaths")] + '''SearchPaths
		{
			game+mod+mod_write+game_write+default_write_path	|gameinfo_path|.
			game+mod	"%s/tf/tf2_textures.vpk"
			game+mod	"%s/tf/tf2_misc.vpk"
			game	"%s/hl2/hl2_textures.vpk"
			game	"%s/hl2/hl2_misc.vpk"
			game	"%s/tf"
			game	"%s/hl2"
			platform	"%s/platform"
			gamebin	"%s/tf/bin"
		}
	}
}
''' % ((T,) * 8)
os.makedirs("mod", exist_ok=True)
open("mod/gameinfo.txt", "w").write(s)

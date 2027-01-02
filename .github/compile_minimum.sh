# Compiles what has to work without the includes of other plugins. Run it from addons/sourcemod/scripting
for file in freak_fortress_2 ff2r_default_abilities ff2r_menu_abilities ff2r_spellmenu_abilities; do
	spcomp -E -O2 -v2 -i "include" $file.sp || exit 1
done

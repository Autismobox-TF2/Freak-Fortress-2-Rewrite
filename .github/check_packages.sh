# Makes the packages of a release, and checks if everything is in them. Run it after compile.sh. It moves files
plugins=$(ls addons/sourcemod/scripting/plugins)
bash -e .github/package.sh || exit 1
for package in New-Server-Files Update-Existing-Server-Files; do
	diff <(echo "$plugins") <(ls $package/addons/sourcemod/plugins) || { echo "::error::$package doesn't have all plugins"; exit 1; }
done
for package in New-Server-Files Update-Existing-Server-Files Ability-Plugins Epic-Scout Gray-Mann Blitzkrieg; do
	[ -n "$(find $package -type f)" ] || { echo "::error::$package is empty"; exit 1; }
done
echo "All packages are complete"

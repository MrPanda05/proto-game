@tool
class_name PrintUpgrades
extends EditorScript

const FOLDER: String = "res://Upgrades/"


func _run() -> void:
	if not DirAccess.dir_exists_absolute(FOLDER):
		push_error("Folder not found: " + FOLDER)
		return

	print("--- Upgrades in %s ---" % FOLDER)
	var count: int = _search_folder(FOLDER)
	print("--- Found %d upgrade(s) ---" % count)


func _search_folder(path: String) -> int:
	var count: int = 0

	for file: String in DirAccess.get_files_at(path):
		if file.get_extension() not in ["tres", "res"]:
			continue

		var resource: Resource = load(path.path_join(file))
		if resource is BaseUpgrade:
			print("%s: %s" % [resource.upgradeName, resource.id])
			count += 1

	for directory: String in DirAccess.get_directories_at(path):
		count += _search_folder(path.path_join(directory))

	return count

extends Node


func load_data(save_path):
	if ResourceLoader.exists(save_path):
		return load(save_path)
	return null


func save_data(data, save_path):
	ResourceSaver.save(data, save_path)

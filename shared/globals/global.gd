extends Node


const DEBUG_DATA_LOCATION = "res://debug_data/"
const RELEASE_DATA_LOCATION = "usr://data/"


func data_location() -> String:
	if OS.is_debug_build():
		return DEBUG_DATA_LOCATION
	return RELEASE_DATA_LOCATION

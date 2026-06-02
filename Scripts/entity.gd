extends CharacterBody3D
class_name Entity

func load_module(module_name: String) -> Node:
	var scene: PackedScene = load("res://Scripts/Player/Modules/" + module_name + "/" + module_name + ".tscn")
	var instance: Node = scene.instantiate()
	add_child(instance)
	return instance

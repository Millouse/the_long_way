extends Node3D

@onready var zombieModel = preload("res://scenes/zombies.tscn")

signal zombie_died

func spawn_zombie() -> void:
	await get_tree().process_frame
	if zombieModel:
		var instance = zombieModel.instantiate()
		var enemies_parent = get_tree().get_current_scene().get_node("enemies")
		enemies_parent.add_child(instance)
		instance.global_position = position
		print("zombie spawned!!")
		var roundSystem = get_node("../../../roundSystem")
		var zombie_script_node = instance.get_node("rig/zombie/CharacterBody3D")
		zombie_script_node.die.connect(roundSystem._on_zombie_died)

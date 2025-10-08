extends Node3D

@onready var zombieModel = preload("res://scenes/zombies.tscn")

signal zombie_died

func spawn_zombie() -> void:
	if zombieModel:
		var instance = zombieModel.instantiate()
		add_child(instance)
		instance.global_position = position
			
		var roundSystem = get_node("../../../roundSystem")
		var zombie_script_node = instance.get_node("rig/zombie/CharacterBody3D")
		zombie_script_node.die.connect(roundSystem._on_zombie_died)

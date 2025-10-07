extends Node3D

@onready var zombieModel = preload("res://scenes/zombies.tscn")

func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	pass

func _on_spawn_zombie_timer_timeout() -> void:
	if zombieModel:
		var instance = zombieModel.instantiate()
		add_child(instance)
		instance.global_position = position

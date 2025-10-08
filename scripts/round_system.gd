extends Node3D

signal round_started
signal round_finished

@onready var spawner_manager: Node3D = $"../gameplay_elements/SpawnerManager"

var rounds = 1
var zombie_left = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawner_manager.round_started.connect(_on_round_started)
	spawner_manager.enemy_spawned.connect(_on_enemy_spawn)
	round_started.connect(spawner_manager._on_round_start)
	begin_round(rounds)
	pass # Replace with function body.

func begin_round(roundss) -> void:
	var nb_zomb_to_spawn = roundss * 5
	zombie_left = nb_zomb_to_spawn
	round_started.emit(nb_zomb_to_spawn)

func _on_zombie_died() -> void:
	zombie_left -= 1
	print("zombie dead!, zombie left = ", zombie_left)
	if zombie_left <= 0:
		emit_signal("round_finished", rounds)

func _on_round_started(round_num: int):
	print("Round ", round_num, " begins!")

func _on_enemy_spawn(spawner_index: int):
	pass
	#print("Zombie spawned by spawner n°", spawner_index)

extends Node3D

signal round_started
signal round_finished

@onready var spawner_manager: Node3D = $"../gameplay_elements/SpawnerManager"
@onready var rounds_number: Label = $"../UI/UI_text/roundsNumber"

var zombie_left = 5

@onready var rounds = 1:
	set(round):
		rounds = round
		rounds_number.text = str(rounds)
		zombie_left = round * 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawner_manager.round_started.connect(_on_round_started)
	spawner_manager.enemy_spawned.connect(_on_enemy_spawn)
	round_started.connect(spawner_manager._on_round_start)
	begin_round(rounds)
	pass # Replace with function body.

func begin_round(roundss) -> void:
	rounds = roundss
	round_started.emit(zombie_left)

func _on_zombie_died() -> void:
	print("_on_zombie_died")
	zombie_left -= 1
	print("zombie dead!, zombie left = ", zombie_left)
	if zombie_left <= 0:
		rounds = rounds + 1
		emit_signal("round_finished", rounds)
		print("ROUND ", rounds - 1, "FININSHED")

func _on_round_started(round_num: int):
	print("Round ", round_num, " begins!")
	begin_round(round_num)

func _on_enemy_spawn(_spawner_index: int):
	pass
	#print("Zombie spawned by spawner n°", spawner_index)
	
func get_rounds() -> int:
	return rounds

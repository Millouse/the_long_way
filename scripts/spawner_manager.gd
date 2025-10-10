extends Node3D

signal round_started(round_number: int)
signal round_spawned(round_number: int)
signal enemy_spawned(spawner_index: int)
signal round_finished

@export var spawners: Array[Node] = []
@export var spawn_delay: float = 0.5

var current_round: int = 0 # for print debug only, not managed here
var enemies_to_spawn: int = 0

func _ready():
	if spawners.is_empty():
		spawners = get_children()

func _on_round_start(nb_zombie) -> void:
	await start_round(nb_zombie)

func start_round(enemy_count: int):
	enemies_to_spawn = enemy_count
	
	print("Starting round %d with %d enemies" % [current_round, enemy_count])
	
	await spawn_enemies_in_cycle(enemy_count)
	
	round_spawned.emit(current_round)
	current_round += 1
	print("Round %d completly spawned!" % current_round)

func spawn_enemies_in_cycle(count: int):
	var spawner_count = spawners.size()
	
	if spawner_count == 0:
		push_error("No spawners available!")
		return
	
	for i in range(count):
		var spawner_index = i % spawner_count
		var spawner = spawners[spawner_index]
		
		if spawner.has_method("spawn_zombie"):
			spawner.spawn_zombie()
			enemy_spawned.emit(spawner_index)
			print("Spawned enemy %d/%d at spawner %d" % [i + 1, count, spawner_index])
		print("-----------")
		await get_tree().process_frame
		#if i < count - 1:
			#await get_tree().create_timer(spawn_delay).timeout

func _on_round_system_round_finished(rounds) -> void:
	print("round ended !")
	await get_tree().create_timer(5.0).timeout
	print("5s finished, emitting round_started signal... (rounds : ", rounds,")")
	emit_signal("round_started", rounds)

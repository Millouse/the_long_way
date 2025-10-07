extends CharacterBody3D

@onready var navigation_agent_3d: NavigationAgent3D = $"../../../NavigationAgent3D"

var player: Node3D

func _ready():
	var scene_root = get_tree().root.get_child(0)
	var player_tree = scene_root.get_node_or_null("player_tree")
	
	if player_tree:
		if player_tree.get_child_count() > 0:
			player = player_tree.get_child(0)

func _process(delta):
	if player:
		navigation_agent_3d.set_target_position(player.global_position)
		
func _physics_process(delta: float) -> void:
	var destination = navigation_agent_3d.get_next_path_position()
	var local_destination = destination - global_position
	var direction = local_destination.normalized()
	
	velocity = direction * 5.0
	move_and_slide()

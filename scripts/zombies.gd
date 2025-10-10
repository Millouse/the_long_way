extends CharacterBody3D

@onready var navigation_agent_3d: NavigationAgent3D = $"../../../NavigationAgent3D"
@onready var animation_player: AnimationPlayer = $AuxScene/AnimationPlayer

var health = 10
var player: Node3D

#var animationState = "none"
#var isAnimPlaying = false

signal die
signal zombie_died

func _ready():
	die.connect(died)
	var scene_root = get_tree().root.get_child(0)
	var player_tree = scene_root.get_node_or_null("player_tree")
	
	if player_tree:
		if player_tree.get_child_count() > 0:
			player = player_tree.get_child(0)

func _process(_delta):
	if player:
		navigation_agent_3d.set_target_position(player.global_position)
		
func _physics_process(_delta: float) -> void:
	# get to next point (follow the player)
	var destination = navigation_agent_3d.get_next_path_position()
	var local_destination = destination - global_position
	var direction = local_destination.normalized()
	
	velocity = direction * 5.0
	move_and_slide()
	
	# look at the player
	look_at(Vector3(player.global_position.x, 1.5, player.global_position.z))
	
	#if not isAnimPlaying:
		#animation_player.play("Zombie_idle")

func take_damage(damage) -> void:
	health -= damage
	if health <= 0:
		emit_signal("die")

func died() -> void:
	emit_signal("zombie_died")
	print("emitted zombie_died")
	queue_free()
	pass

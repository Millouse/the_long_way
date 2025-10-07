extends Camera3D

@onready var fps_rig: Node3D = $fps_rig
@onready var animation_player: AnimationPlayer = $fps_rig/shotgun/AnimationPlayer

signal fire_gun

var is_gun_equip = true

func _process(delta: float) -> void:
	fps_rig.position.x = lerp(fps_rig.position.x, 0.0, delta * 5)
	fps_rig.position.y = lerp(fps_rig.position.y, 0.0, delta * 5)
	
func sway(sway_amount):
	fps_rig.position.x -= sway_amount.x * 0.00005
	fps_rig.position.y += sway_amount.y * 0.00005

func _input(event: InputEvent) -> void:
	if is_gun_equip:
		if event.is_action_pressed("fire"):
			animation_player.play("fire")
			emit_signal("fire_gun")
	if event.is_action_pressed("equip_gun"):
		is_gun_equip = !is_gun_equip
		if !is_gun_equip:
			animation_player.play("pull_away")
		else:
			animation_player.play("pull_up")

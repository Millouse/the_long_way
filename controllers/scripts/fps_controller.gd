class_name PlayerController
extends CharacterBody3D

@onready var camera_controller_anchor: Marker3D = $CameraHolderAnchor
@onready var view_model_camera: Camera3D = $CameraHolder/Camera3D/SubViewportContainer/SubViewport/view_model_camera

func _ready() -> void:
	$CameraHolder/Camera3D/SubViewportContainer/SubViewport.size = DisplayServer.window_get_size()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		view_model_camera.sway(Vector2(event.relative.x, event.relative.y))

func _physics_process(_delta: float) -> void:
	$CameraHolder/Camera3D/SubViewportContainer/SubViewport/view_model_camera.global_transform = camera_controller_anchor.global_transform
	
	# WASD movement vector
	var input_dir: Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	
	# super basic locomotion
	var new_velocity = Vector2.ZERO
	var direction: Vector3 = (transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()
	if direction:
		new_velocity = Vector2(direction.x, direction.z) * 7.0
	velocity = Vector3(new_velocity.x, velocity.y, new_velocity.y)
	move_and_slide()

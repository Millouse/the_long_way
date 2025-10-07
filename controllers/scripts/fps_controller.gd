class_name PlayerController
extends CharacterBody3D

@onready var camera_controller_anchor: Marker3D = $CameraHolderAnchor
@onready var view_model_camera: Camera3D = $CameraHolder/Camera3D/SubViewportContainer/SubViewport/view_model_camera
@onready var camera_fps: Camera3D = $CameraHolder/Camera3D
@onready var camera_holder: CameraController = $CameraHolder

var bullet_test = preload("res://scenes/bullet_test.tscn")

var sprinting : bool = false

# Movement settings
const MOVE_SPEED_WALKING := 7.0
const MOVE_SPEED_SPRINTING := 15.0
const JUMP_VELOCITY := 5.0
const GRAVITY := 9.1
const ACCELERATION := 50.0
const DECELERATION := 50.0

func _ready() -> void:
	$CameraHolder/Camera3D/SubViewportContainer/SubViewport.size = DisplayServer.window_get_size()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		view_model_camera.sway(Vector2(event.relative.x, event.relative.y))
	if Input.is_physical_key_pressed(KEY_SHIFT) :
		sprinting = true
	else:
		sprinting = false

func _physics_process(delta: float) -> void:
	$CameraHolder/Camera3D/SubViewportContainer/SubViewport/view_model_camera.global_transform = camera_controller_anchor.global_transform

	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	else:
		if Input.is_action_just_pressed("jump"):
			velocity.y = JUMP_VELOCITY

	var input_dir: Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction: Vector3 = (transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()

	var target_velocity: Vector3 = Vector3.ZERO
	if direction != Vector3.ZERO:
		if sprinting:
			target_velocity = direction * MOVE_SPEED_SPRINTING
		else:
			target_velocity = direction * MOVE_SPEED_WALKING

	var horizontal_velocity := Vector3(velocity.x, 0, velocity.z)

	if direction != Vector3.ZERO:
		horizontal_velocity = horizontal_velocity.lerp(target_velocity, ACCELERATION * delta)
	else:
		horizontal_velocity = horizontal_velocity.move_toward(Vector3.ZERO, DECELERATION * delta)

	velocity.x = horizontal_velocity.x
	velocity.z = horizontal_velocity.z

	move_and_slide()

func _on_view_model_camera_fire_gun() -> void:
	var space_state = camera_fps.get_world_3d().direct_space_state
	var screen_center = get_viewport().size / 2
	var origin = camera_fps.project_ray_origin(screen_center)
	var end = camera_fps.project_ray_normal(screen_center) * 1000
	var query = PhysicsRayQueryParameters3D.create(origin, end)
	query.collide_with_bodies = true
	var result = space_state.intersect_ray(query)
	if result:
		var hit_obj = result.get("collider")
		if hit_obj.has_method("take_damage"):
			hit_obj.take_damage(15)
		
		# spawn bullet for debug
		var instancee = bullet_test.instantiate()
		get_tree().root.add_child(instancee)
		instancee.global_position = result.get("position")
		await get_tree().create_timer(5).timeout
		instancee.queue_free()
	pass # Replace with function body.

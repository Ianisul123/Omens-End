
extends CharacterBody3D

var speed = 5.0
var sprint_speed = 8.0
var mouse_sensitivity = 0.002

@onready var camera = $Camera3D
@onready var flashlight = $Camera3D/Flashlight

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event):
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse_sensitivity)
		camera.rotate_x(-event.relative.y * mouse_sensitivity)
		camera.rotation.x = clamp(camera.rotation.x, -1.5, 1.5)

	if Input.is_action_just_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_F:
		flashlight.visible = not flashlight.visible

func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= 9.8 * delta

	var input = Input.get_vector("MoveLeft", "MoveRight", "MoveForward", "MoveBack")
	var direction = transform.basis * Vector3(input.x, 0, input.y)

	var current_speed = speed

	if Input.is_action_pressed("Sprint"):
		current_speed = sprint_speed

	velocity.x = direction.x * current_speed
	velocity.z = direction.z * current_speed

	move_and_slide()

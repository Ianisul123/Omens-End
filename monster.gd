
extends CharacterBody3D
@onready var monster_animation = $CreatureAnimation/AnimationPlayer

var speed: float = 3.5
var player: CharacterBody3D
var active = false

func _ready():
	add_to_group("monster")
	
func _physics_process(delta):
	if not active or stunned or not is_instance_valid(player):
		return

	if not is_on_floor():
		velocity.y -= 9.8 * delta

	var direction = player.global_position - global_position
	direction.y = 0

	if direction.length() > 0.1:
		direction = direction.normalized()
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
		look_at(
			Vector3(player.global_position.x, global_position.y, player.global_position.z),
			Vector3.UP
		)
	else:
		velocity.x = 0
		velocity.z = 0

	move_and_slide()

	var distance = Vector2(
		global_position.x - player.global_position.x,
		global_position.z - player.global_position.z
).length()

	if distance < 2.5:
		active = false
		get_tree().current_scene.game_over()

func start_chase(target: CharacterBody3D):
	player = target
	active = true
	show()
var stunned = false


func stun(duration):
	if stunned:
		return

	stunned = true
	velocity = Vector3.ZERO

	await get_tree().create_timer(duration).timeout

	if is_inside_tree():
		stunned = false

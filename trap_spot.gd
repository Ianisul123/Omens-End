
extends Area3D

var trap_built = false
var trap_used = false

@onready var trap_mesh = $MeshInstance3D


func _ready():
	body_entered.connect(_on_body_entered)


func _process(_delta):
	if Input.is_action_just_pressed("interact"):
		if trap_built:
			return

		for body in get_overlapping_bodies():
			if body.name == "Player":
				build_trap()
				break


func build_trap():
	var world = get_tree().current_scene

	if world.use_wood(2):
		trap_built = true
		world.add_trap()
		trap_mesh.scale = Vector3(0.6, 4.0, 0.6)
		print("Trap built!")
	else:
		print("Not enough wood! Need 2 wood.")


func _on_body_entered(body):
	if not trap_built or trap_used:
		return

	if body.is_in_group("monster"):
		trap_used = true
		body.stun(5.0)
		print("Monster trapped for 5 seconds!")

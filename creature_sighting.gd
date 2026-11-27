extends Node3D

@export var run_speed := 7.0    # how fast it runs away

# Links to the child nodes
@onready var spawn_point = $SpawnPoint
@onready var escape_point = $EscapePoint
@onready var trigger_area = $TriggerArea
@onready var creature = $CreatureHolder/CreatureAnimation
@onready var anim_player = $CreatureHolder/CreatureAnimation/AnimationPlayer
@onready var spare_1 = $CreatureHolder/CreatureAnimation/RunTurn
@onready var spare_2 = $CreatureHolder/CreatureAnimation/SlowWalk

# Current state
var running = false


func _ready():
	# Hide the spare characters, only the running one is seen
	spare_1.visible = false
	spare_2.visible = false
	creature.visible = false

	# Make the run animation loop, so it keeps running the whole way
	anim_player.get_animation("RunTurn").loop_mode = Animation.LOOP_LINEAR

	trigger_area.body_entered.connect(_on_player_entered)


# The moment the player walks in: creature appears and instantly runs
func _on_player_entered(body):
	if body.name == "Player":
		creature.global_position = spawn_point.global_position
		creature.visible = true
		running = true
		anim_player.play("RunTurn")


func _process(delta):
	if running:
		# Run toward the escape point, facing the way it runs
		var to_escape = escape_point.global_position - creature.global_position
		creature.global_position += to_escape.normalized() * run_speed * delta
		creature.look_at(escape_point.global_position, Vector3.UP)

		# Reached the escape point → gone
		if to_escape.length() < 0.5:
			creature.visible = false
			running = false

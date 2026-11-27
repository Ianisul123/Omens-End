
extends Node3D

@onready var night_timer = $NightTimer
@onready var timer_label = $HUD/TimerLabel
@onready var wood_label = $HUD/WoodLabel
@onready var trap_label = $HUD/TrapLabel
@onready var interaction_label = $HUD/InteractionLabel

@onready var monster = $Monster
@onready var player = $Player
@onready var trap_ray = $Player/Camera3D/TrapRayCast
@onready var message_label = $HUD/MessageLabel
@onready var end_screen = $HUD/EndScreen
@onready var end_label = $HUD/EndScreen/EndLabel

var trap_scene = preload("res://PlaceableTrap.tscn")
var night_finished = false
var wood_count = 0
var traps_built = 0

var current_phase = "preparation"
var survival_duration = 60.0


func _ready():
	monster.hide()
	monster.active = false
	end_screen.hide()
	_ready_message_system()
	show_message("COLLECT WOOD. BUILD TRAPS. SURVIVE THE NIGHT.")


func _process(_delta):
	interaction_label.text = ""

	if night_finished:
		return

	var time_left = int(ceil(night_timer.time_left))
	var minutes = int(time_left / 60)
	var seconds = time_left % 60

	if current_phase == "preparation":
		timer_label.text = "Preparation - %02d:%02d" % [minutes, seconds]
	else:
		timer_label.text = "Survive! - %02d:%02d" % [minutes, seconds]

	if night_timer.is_stopped():
		if current_phase == "preparation":
			start_survival()
		else:
			finish_night()


func start_survival():
	current_phase = "survival"
	night_timer.start(survival_duration)

	monster.start_chase(player)
	show_message("THE CREATURE IS COMING!")

	print("Survival phase started! The creature is coming!")

func finish_night():
	if night_finished:
		return

	night_finished = true
	monster.active = false
	night_timer.stop()

	timer_label.text = "Night Survived!"

	end_label.text = "NIGHT SURVIVED"
	end_label.add_theme_color_override("font_color", Color("#A3B18A"))
	end_screen.show()

	print("You survived Night 1!")

func game_over():
	if night_finished:
		return

	night_finished = true
	monster.active = false
	night_timer.stop()

	timer_label.text = "Game Over!"

	end_label.text = "GAME OVER"
	end_label.add_theme_color_override("font_color", Color("#B83A3A"))
	end_screen.show()

	print("The creature caught you!")

func add_wood():
	wood_count += 1
	wood_label.text = "Wood: " + str(wood_count)
	show_message("+1 WOOD COLLECTED")


func use_wood(amount):
	if wood_count >= amount:
		wood_count -= amount
		wood_label.text = "Wood: " + str(wood_count)
		return true

	return false


func add_trap():
	traps_built += 1
	trap_label.text = "Traps: " + str(traps_built)

func place_trap():
	if night_finished:
		return

	if current_phase != "preparation":
		return

	trap_ray.force_raycast_update()

	if not trap_ray.is_colliding():
		print("Look at the ground to place a trap!")
		return

	if not use_wood(2):
		show_message("NOT ENOUGH WOOD - NEED 2")
		print("Not enough wood! Need 2 wood.")
		return

	var trap = trap_scene.instantiate()
	add_child(trap)
	trap.global_position = trap_ray.get_collision_point()
	add_trap()
	show_message("TRAP PLACED - 2 WOOD")

	print("Trap placed!")
func _unhandled_key_input(event):
	if event is InputEventKey:
		if event.pressed and not event.echo and event.keycode == KEY_T:
			place_trap()
var message_timer: Timer

func _ready_message_system():
	message_label.text = ""
	message_timer = Timer.new()
	message_timer.one_shot = true
	add_child(message_timer)
	message_timer.timeout.connect(_hide_message)


func show_message(message: String):
	message_label.text = message
	message_timer.start(2.0)


func _hide_message():
	message_label.text = ""

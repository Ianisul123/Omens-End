
extends StaticBody3D

@onready var interaction_area = $InteractionArea

func _process(_delta):
	var world = get_tree().current_scene
	var interaction_label = world.get_node("HUD/InteractionLabel")

	for body in interaction_area.get_overlapping_bodies():
		if body is CharacterBody3D:
			interaction_label.text = "Press E to collect wood"

			if Input.is_action_just_pressed("interact"):
				world.add_wood()
				print("Wood collected!")
				queue_free()

			return

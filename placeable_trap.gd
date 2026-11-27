
extends Area3D

var trap_used = false

func _ready():
	body_entered.connect(_on_body_entered)


func _on_body_entered(body):
	if trap_used:
		return

	if body.is_in_group("monster"):
		trap_used = true
		body.stun(5.0)
		print("Monster trapped for 5 seconds!")

extends VehicleBody3D

@export var speed_kmh := 45.0

func _physics_process(delta):
	var dir := Input.get_axis("brake", "accelerate")
	var forward := -global_transform.basis.z          # the car's own forward axis
	var v := linear_velocity
	var forward_speed := dir * speed_kmh / 6
	v.x = -dir * speed_kmh / 6
	v.z = 0.0
	linear_velocity = v
	steering = 0.0

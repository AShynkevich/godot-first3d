extends Area3D

const SPEED = 55.0
const RANGE = 40.0

var traveled_distance = 0.0

func _physics_process(delta: float) -> void:
	var movement = SPEED * delta
	position += -transform.basis.z * movement
	traveled_distance += movement
	if traveled_distance > RANGE:
		queue_free()

func _on_body_entered(body: Node3D) -> void:
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage()

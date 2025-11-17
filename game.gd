extends Node3D

@onready var player = preload("res://player/player.tscn").instantiate() 
@onready var start_point: Marker3D = %StartPoint

func _ready() -> void:
	add_child(player)
	to_start_point()

func _physics_process(delta: float) -> void:
	if player.position.y < -20.0:
		to_start_point()
		
func to_start_point(): 
	player.global_transform = start_point.global_transform
	player.velocity.y = 0.0
	player.reset_rotation()

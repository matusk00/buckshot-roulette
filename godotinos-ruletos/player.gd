extends Node3D

@export var head: Node3D
@export var camera: Camera3D
const SENSITIVITY = 0.004


func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


func _unhandled_input(event):
	if event is InputEventMouseMotion:
		camera.rotate_y(-event.relative.x * SENSITIVITY)
		camera.rotate_x(-event.relative.y * SENSITIVITY)
		camera.rotation.y = clamp(camera.rotation.y, deg_to_rad(-60), deg_to_rad(60))
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-45), deg_to_rad(45))
		camera.rotation.z = 0

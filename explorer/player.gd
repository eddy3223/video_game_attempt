extends CharacterBody2D

## Top-down movement (no gravity). Use arrow keys or WASD.

const SPEED = 300.0

## Track keys so movement works even when Input.is_key_pressed doesn't (e.g. focus issues).
var _move_up := false
var _move_down := false
var _move_left := false
var _move_right := false


func _ready() -> void:
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	set_process_unhandled_key_input(true)
	print("Player ready. Click the GAME WINDOW (blue square), then press WASD or arrows.")


func _unhandled_key_input(event: InputEvent) -> void:
	if not event is InputEventKey:
		return
	var key := (event as InputEventKey)
	var pressed := key.pressed and not key.echo
	match key.keycode:
		KEY_W, KEY_UP:
			_move_up = pressed
		KEY_S, KEY_DOWN:
			_move_down = pressed
		KEY_A, KEY_LEFT:
			_move_left = pressed
		KEY_D, KEY_RIGHT:
			_move_right = pressed


func _physics_process(_delta: float) -> void:
	var direction := Vector2.ZERO
	if _move_up:
		direction.y += 1
	if _move_down:
		direction.y -= 1
	if _move_left:
		direction.x += 1
	if _move_right:
		direction.x -= 1
	direction = direction.normalized()
	velocity = direction * SPEED
	move_and_slide()

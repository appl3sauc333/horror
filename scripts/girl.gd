extends CharacterBody2D

var SPEED = 200.0
var sprint_speed = 800.0
var max_speed = 900.0
@onready var animation = $animations_for_girl

func _physics_process(_delta: float) -> void:
	var side_ways := Input.get_axis("move_left","move_right")
	var up_n_down := Input.get_axis("move_up","move_down")
	
	if side_ways:
		velocity.x = side_ways * SPEED
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	if up_n_down:
		velocity.y = up_n_down * SPEED
	
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)
	if Input.is_action_just_pressed("sprint"):
		max_speed = sprint_speed
	
	else:
		max_speed = SPEED
		
	if up_n_down < 0:
		animation.play("back walk")
	elif up_n_down > 0:
		animation.play("front walk")
		
	elif side_ways:
		velocity.x = side_ways * SPEED
		animation.play("walking")
		animation.flip_h = side_ways < 0
		
	else:
		animation.play("idle")
		
		
	move_and_slide()
	

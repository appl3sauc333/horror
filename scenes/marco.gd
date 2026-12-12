extends CharacterBody2D

@onready var marco_p = get_parent()
var girl_in_range := true
@export var follow_speed = 4.0
@onready var girl = get_tree().get_first_node_in_group("girl")
@onready var animation := $animations_for_marco

func _on_body_entered(body):
	if body.is_in_group("girl"):
		marco_p.girl_is_in_range = true
		
func _on_body_exited(body):
	if body.is_in_group("girl"):
		marco_p.girl_is_in_range = false
		
func _process(delta):
	if girl_in_range and girl:
		var target = girl.global_position
		global_position = global_position.lerp(target, follow_speed * delta)
		animation.play("walk-front")

class_name Player
extends CharacterBody2D


var _current_move_state: MovementState

var can_change_animation: bool = true

@onready var movement_state_machine: MovementStateMachine = $MovementStateMachine
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var player_move_component: PlayerMoveComponent = $Components/PlayerMoveComponent


func _ready() -> void:
	_current_move_state = movement_state_machine.current_state


func _physics_process(_delta: float) -> void:
	_current_move_state = movement_state_machine.current_state
	
	var direction: float = player_move_component.get_movement_direction()
	
	if can_change_animation:
			if not is_zero_approx(direction):
				animated_sprite_2d.flip_h = true if direction == -1 else false
				animated_sprite_2d.play("walk")
			else:
				animated_sprite_2d.play("idle")
			
			if Input.is_action_just_pressed("punch"):
				animated_sprite_2d.play("punch")
				can_change_animation = false

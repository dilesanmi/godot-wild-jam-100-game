extends CharacterBody2D

signal died
signal health_changed(new_health:int)

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 450.0

const STRENGTH=20
const KNOCKBACK_FORCE=50

var max_health: int
var health : int

var last_direction:= Vector2.UP
var is_alive:bool=true
var can_move:=true
var is_attacking: bool
var hitbox_offset: Vector2

func _ready() -> void:

	Dialogic.timeline_started.connect(_on_dialogue_started)
	Dialogic.timeline_ended.connect(_on_dialogue_ended)
	
	



func _on_dialogue_started()-> void:
	can_move=false
	play_animation("idle",last_direction)
	
func _on_dialogue_ended()-> void:
	can_move=true
	
func _physics_process(delta: float) -> void:
	
	if !is_alive: return
	
	if !can_move:return
	
	if Input.is_action_just_pressed("interact") && !is_attacking:
		print("interacting time")
	
	if is_attacking:
		velocity=Vector2.ZERO;
		
		return

	process_movement()
	process_animation()
	move_and_slide()
	

#Movement and animation
func process_movement() -> void:
	var direction := Input.get_vector("move_left", "move_right","move_up","move_down")
	
	if(direction!=Vector2.ZERO):
		velocity= direction * SPEED
		last_direction=direction
	else:
		velocity=Vector2.ZERO
			

func process_animation()-> void:
	if is_attacking:
		return;
	if velocity!=Vector2.ZERO:
		play_animation("walk",last_direction)
	else:
		play_animation("idle",last_direction)


func play_animation(prefix:String, direction:Vector2)-> void:
	
	
	if direction.x!=0:
		sprite.flip_h=direction.x<0
		sprite.play(prefix+"_right")
	elif direction.y<0:
		sprite.play(prefix+"_up")
	else:
		sprite.play(prefix+"_down")
		

func _on_animated_sprite_2d_animation_finished() -> void:
	is_attacking= !is_attacking

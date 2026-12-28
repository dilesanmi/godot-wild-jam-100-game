extends CharacterBody2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var sprite_frames: SpriteFrames

@export var direction:= Vector2.DOWN
@export var timeline_id: String

const SPEED = 300.0
const JUMP_VELOCITY = -400.0



var interactable:=false

func _ready() -> void:
	
	if sprite_frames:
		print("CHANGE")
		sprite.sprite_frames=sprite_frames
	
	var prefix="idle"
	if direction.x!=0:
		sprite.flip_h=direction.x<0
		sprite.play(prefix+"_right")
	elif direction.y<0:
		sprite.play(prefix+"_up")
	else:
		sprite.play(prefix+"_down")
	

func _process(_delta: float) -> void:
	if(interactable && Input.is_action_just_pressed("interact") && Dialogic.current_timeline == null):
		Dialogic.start(timeline_id)


func _on_sight_body_entered(body: Node2D) -> void:
	if(body.name=="Player"):
		interactable=true


func _on_sight_body_exited(body: Node2D) -> void:
	if(body.name=="Player"):
		interactable=false

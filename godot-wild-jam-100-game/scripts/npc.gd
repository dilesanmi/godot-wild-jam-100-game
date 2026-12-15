extends CharacterBody2D


@export var timeline_id: String

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var interactable:=false

func _process(_delta: float) -> void:
	if(interactable && Input.is_action_just_pressed("interact") && Dialogic.current_timeline == null):
		Dialogic.start(timeline_id)


func _on_sight_body_entered(body: Node2D) -> void:
	if(body.name=="Player"):
		interactable=true


func _on_sight_body_exited(body: Node2D) -> void:
	if(body.name=="Player"):
		interactable=false

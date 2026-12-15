extends Area2D

@export var timeline_id: String
var interactable:=false

func _process(_delta: float) -> void:
	if(interactable && Input.is_action_just_pressed("interact") && Dialogic.current_timeline == null):
		Dialogic.start(timeline_id)

func _on_body_entered(body: Node2D) -> void:
	if(body.name=="Player"):
		print("speech ready")
		interactable=true


func _on_body_exited(body: Node2D) -> void:
	if(body.name=="Player"):
		print("speech unready")
		interactable=false

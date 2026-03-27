extends Area2D

@onready var dialog_label: Label = $Dialog/Label

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node):
	if body.name == "Player":
		dialog_label.text = "欢迎来到村庄！"
func _on_body_exited(body: Node):
	if body.name == "Player":
		dialog_label.text = ""

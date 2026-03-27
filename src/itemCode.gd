extends Area2D

# 当玩家触碰时触发
func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	# 只响应 Player 节点
	if body is CharacterBody2D and body.name == "Player":
		# 通知玩家背包添加鱼
		body.add_item("fish")
		# 销毁这条鱼
		queue_free()

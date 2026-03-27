extends CharacterBody2D

@export var speed: float = 250.0
@export var map_max_x: float = 1600.0

# 背包：用字典存储物品和数量
var backpack: Dictionary = {}

# 添加物品到背包
func add_item(item_name: String) -> void:
	if backpack.has(item_name):
		backpack[item_name] += 1
	else:
		backpack[item_name] = 1
	# 通知背包UI更新
	get_tree().root.get_node("MainInterface/BackpackUI").update_backpack(backpack)

func _physics_process(delta: float) -> void:
	var input_dir: Vector2 = Input.get_vector("left", "right", "up", "down")
	input_dir = input_dir.normalized()
	velocity = input_dir * speed
	move_and_slide()
	position.x = clamp(position.x, 0, map_max_x)
	position.y = clamp(position.y, 0, 600) # 固定在地面
	if Input.is_action_just_pressed("toggle_backpack"):
		get_parent().get_node("BackpackUI").toggle_backpack()

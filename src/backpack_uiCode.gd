extends Control

# 预先获取子节点（确保路径和你的场景结构一致）
@onready var backpack_panel: PanelContainer = $BackpackPanel
@onready var item_list: VBoxContainer = $BackpackPanel/ItemList
@onready var title_label: Label = $BackpackPanel/Title

# 鱼的图标路径（改成你自己的鱼图片路径）
@export var fish_icon_path: String = "res://picture/Tiles/Characters/tile_0013.png"

# 切换背包显示/隐藏
func toggle_backpack() -> void:
	visible = !visible
	print("背包当前状态：", visible)  # 调试用，可删

# 更新背包物品显示
func update_backpack(backpack: Dictionary) -> void:
	# 先清空旧物品
	for child in item_list.get_children():
		child.queue_free()
	
	# 遍历背包，添加新物品行
	for item_name in backpack:
		var count = backpack[item_name]
		
		# 创建一行物品（水平布局）
		var item_row = HBoxContainer.new()
		item_list.add_child(item_row)
		
		# 物品图标
		var icon = TextureRect.new()
		if item_name == "fish":
			icon.texture = load(fish_icon_path)
		icon.custom_minimum_size = Vector2(32, 32)
		item_row.add_child(icon)
		
		# 物品名称
		var name_label = Label.new()
		name_label.text = item_name
		name_label.custom_minimum_size = Vector2(80, 32)
		item_row.add_child(name_label)
		
		# 物品数量
		var count_label = Label.new()
		count_label.text = "x" + str(count)
		item_row.add_child(count_label)

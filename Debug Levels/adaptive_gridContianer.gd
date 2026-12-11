extends GridContainer

@export var item_min_width: float = 200.0

func _ready() -> void:
	resized.connect(_on_resized)
	_on_resized()

func _on_resized() -> void:
	if size.x <= 0:
		return

	var h_sep := get_theme_constant("h_separation")
	var available_width := size.x

	var max_cols := maxi(1, int((available_width + h_sep) / (item_min_width + h_sep)))

	columns = max_cols

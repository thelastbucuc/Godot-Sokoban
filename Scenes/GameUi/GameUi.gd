extends Control


class_name GameUi


@onready var level_label: Label = $MC/VB/HB/LevelLabel
@onready var moves_label: Label = $MC/VB/HB2/MovesLabel
@onready var best_label: Label = $MC/VB/HB3/BestLabel
@onready var game_over_npr: NinePatchRect = $GameOverNpr
@onready var moves_took_label: Label = $GameOverNpr/MC/VB/VB/MovesTookLabel
@onready var record_label: Label = $GameOverNpr/MC/VB/VB/RecordLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var ln: String = GameManager.get_level_selected()
	level_label.text = ln
	if GameManager.has_level_score(ln):
		best_label.text = str(GameManager.get_best_score(ln))
	

func set_moves_label(moves: int) -> void:
	moves_label.text = str(moves)


func game_over(moves_made: int, was_best: bool) -> void:
	moves_took_label.text = "You took %d moves" % moves_made
	record_label.visible = was_best
	game_over_npr.show()

extends Node

@onready var score_label: RichTextLabel = %ScoreLabel
var score = 0

func add_coin():
	score += 1
	score_label.text = "Coin: " + str(score)

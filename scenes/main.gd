
extends Control

var game: GameState


func _ready() -> void:
	game = GameState.new()
	game.start_new_game()

	print("UNRELIABLE MECHANIC")
	print("-------------------")
	print("Stream: ", game.stream_number)
	print("Energy: ", game.energy)
	print("Burnout: ", game.burnout)
	print("Mood: ", game.mood)
	print("Viewers: ", game.viewers)
	print("Viewer goal: ", game.viewer_goal)
	print("Actions remaining: ", game.actions_remaining())

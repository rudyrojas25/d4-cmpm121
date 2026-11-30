## One run at the game: the board and the dragon on it, from the first tick until the
## run ends. Rules that involve more than the dragon (food, score, what the dragon can
## run into) belong here, so Dragon stays about movement and app/ only draws.
class_name Session
extends RefCounted

var board: Board
var dragon: Dragon
var food := Vector2i(-1, -1)
var random = RandomNumberGenerator.new()

func _init(grid_size: Vector2i, game_seed: int) -> void:
	board = Board.bordered(grid_size)
	dragon = Dragon.new(grid_size)
	
	random.seed = game_seed
	var free_cells : Array[Vector2i] = []
	for tile in board.tiles:
		if tile in dragon.body:
			continue
		if board.is_solid(tile):
			continue
		free_cells.append(tile)
	
	if !free_cells.is_empty():
		var random_cell := free_cells[random.randi_range(0, free_cells.size() - 1)]
		food = random_cell

## One step of the rules. TODO for D4: food, growth, and collisions with the dragon's
## own body and with solid tiles (board.is_solid). Each needs the dragon and something
## else, which is why they go here rather than in Dragon.tick.
func tick() -> void:
	dragon.tick()
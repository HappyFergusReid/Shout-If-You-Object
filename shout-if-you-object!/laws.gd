extends Node

class Law:
	var name: String
	var description: String
	var law_tags: Dictionary
	var effects: Dictionary
	var one_use_only: bool
	
	func _init(c_name,c_text,c_tags,c_effects, c_one_use_only) -> void:
		name = c_name
		description = c_text
		law_tags = c_tags
		effects = c_effects
		one_use_only = c_one_use_only
		
		
# "rural_tax", "balance_of_power", "security", "education", "industry_tax", "army", "industry"
#starting laws (aveliable without anything, after the games starts)
var reduce_rural_tax: Law = Law.new(
	"Reduction of the Noble Land Tax",
	'Reduction of the tax imposed on rural landowners by 2 percentage points, pursuant to the Tax Reform Act of November 4, 1757.',
	{"rural_tax":-1},
	{"rural_tax":-0.02},
	false
)
var increase_rural_tax: Law = Law.new(
	"Increase of the Noble Land Tax",
	'Increase of the tax imposed on rural landowners by 2 percentage points, pursuant to the Tax Reform Act of November 4, 1757.',
	{"rural_tax":1},
	{"rural_tax":0.02},
	false
)
var reduce_industrial_tax: Law = Law.new(
	"Reduction of the Manufactory Tax",
	'Reduction of the tax imposed on workshop and manufactory owners by 2 percentage points, pursuant to the Tax Reform Act of November 4, 1757.',
	{"industry_tax":-1},
	{"industry_tax":-0.02},
	false
)
var increase_industrial_tax: Law = Law.new(
	"Increase of the Manufactory Tax",
	'Increase of the tax imposed on workshop and manufactory owners by 2 percentage points, pursuant to the Tax Reform Act of November 4, 1757.',
	{"industry_tax":1},
	{"industry_tax":0.02},
	false
)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

extends Node


var sejm_all_factions = [ # factions that are curently in sejm, not all exsiting
	SejmFactions.faction_magnaci,
	SejmFactions.faction_jurgieltnicy,
	SejmFactions.faction_reformatorzy,
	SejmFactions.faction_niezalezni,
	SejmFactions.faction_lojalisci,
	SejmFactions.faction_biedota
]

func call_vote(law_tags):
	var total_sets = 0
	for faction in sejm_all_factions:
		total_sets += faction.seats
	#print(total_seats)
	var support = 0
	for faction in sejm_all_factions:
		support += faction.calc_support(law_tags)
		print(faction.faction_name, " voted yes ", faction.calc_support(law_tags), " out of ", faction.seats)
	if support > int(total_sets/2):
		return [true, support, total_sets]
	else:
		return [false, support, total_sets]
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	#testy zeby zobaczyc czy glosowania działaja ( tak, działaja :D )
	print("głosowanie na: wyższe podatki dla miast aby rozwijac edukacje")
	print(call_vote({"industry_tax":2, "education":2}))
	print("")
	
	print("głosowanie na: wyższe podatki dla szlachty, niższe podatki dla miast")
	print(call_vote({"rural_tax":1, "industry_tax":-1}))
	print("")
	
	print("głosowanie na: znacznie wyższe podatki dla schlachy aby powolac komisje policji obojga narodow")
	print(call_vote({"rural_tax":2, "security":3, "balance_of_power":1}))
	print("")
	
	print("głosowanie na: ciecie wydatkow na edukacjie aby zmniejszyc podatki dla szlachty")
	print(call_vote({"rural_tax":-1, "education":-2}))
	print("")
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

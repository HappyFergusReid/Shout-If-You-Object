extends Node
# na start 300 infuence 
class Faction:
	var faction_name: String
	var faction_icon: String
	
	var is_in_sejm: bool
	var seats: int
	var tag_opinion: Dictionary
	var agent_opinion: int
	
	func _init(c_faction_name,c_faction_icon,c_is_in_sejm, c_seats, c_tag_opinion, c_agent_opinion) -> void:
		faction_name = c_faction_name
		faction_icon = c_faction_icon
	
		is_in_sejm = c_is_in_sejm
		seats = c_seats
		tag_opinion = c_tag_opinion
		agent_opinion = c_agent_opinion
		
	func calc_law_opinion(law_tags):
		var law_opinion = agent_opinion
		for tag in law_tags:
			law_opinion += (law_tags[tag] * tag_opinion[tag])			
		return law_opinion	
		
	func calc_support(law_tags, bonus=0):
		var total_opinion = calc_law_opinion(law_tags) + bonus
		#print(seats , " -> " , total_opinion)
		match total_opinion:
			0:
				return int(seats * 0.5)
			1:
				return int(seats * 0.6)
			2:
				return int(seats * 0.7)
			3:
				return int(seats * 0.8)
			4:
				return int(seats * 0.9)
			-1:
				return int(seats * 0.4)
			-2:
				return int(seats * 0.3)
			-3:
				return int(seats * 0.2)
			-4:
				return int(seats * 0.1)
			_ when total_opinion > 4:
				return int(seats * 1)
			_ when total_opinion < -4:
				return int(seats * 0)
				



# na start sa w sejmie
var faction_magnaci: Faction = Faction.new("magnaci","",true,120,{
	"rural_tax":-2, "ballance_of_power":-1, "security":1, "education":0, "industry_tax":2
},-1) # <-- agent opinion
var faction_jurgieltnicy: Faction = Faction.new("jurgieltnicy","",true,80,{
	"rural_tax":-2, "ballance_of_power":-3, "security":0, "education":-1, "industry_tax":1
},-2) # <-- agent opinion
var faction_reformatorzy: Faction = Faction.new("reformatorzy","",true,45,{
	"rural_tax":-1, "ballance_of_power":1, "security":2, "education":3, "industry_tax":-1
},1) # <-- agent opinion
var faction_niezalezni: Faction = Faction.new("niezależna szlachta średnia","",true,40,{
	"rural_tax":-1, "ballance_of_power":-1, "security":1, "education":0, "industry_tax":0
},0) # <-- agent opinion
var faction_lojalisci: Faction = Faction.new("lojaliści","",true,15,{
	"rural_tax":-1, "ballance_of_power":2, "security":2, "education":0, "industry_tax":0
},2) # <-- agent opinion

#na start nie ma ich w sejmie
var faction_kapitalisci: Faction = Faction.new("stronnictwo przemysłowe","",false,0,{
	"rural_tax":1, "ballance_of_power":0, "security":1, "education":2, "industry_tax":-2
},1) # <-- agent opinion
var faction_biedota: Faction = Faction.new("uboga szlachta","",false,0,{
	"rural_tax":-3, "ballance_of_power":0, "security":1, "education":0, "industry_tax":1
},0) # <-- agent opinion


#przykłady praw
# {"rural_tax":1, "security":1}
# {"rural_tax":-1}
# {"ballance_of_power":2}
# {"industry_tax":2, "education":2}
# {"rural_tax":1, "industry_tax":-1}
# {"rural_tax":-1, "industry_tax":2, "education":2, "ballance_of_power":1}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	#print(" opinion: ", faction_magnaci.calc_law_opinion({"rural_tax":1, "security":1}))
	#print(" opinion: ", faction_magnaci.calc_law_opinion({"rural_tax":-1, "industry_tax":1}))
	#print(" opinion: ", faction_reformatorzy.calc_law_opinion({"industry_tax":2, "education":2}))
	
	#print(faction_magnaci.calc_support({"rural_tax":-1, "industry_tax":1}))
	#print(faction_magnaci.calc_support({"rural_tax":1, "security":1}))
	#print(faction_reformatorzy.calc_support({"industry_tax":2, "education":2}))
	pass 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

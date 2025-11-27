extends Control

var ItemWeightedDict: WeightedDictionary


func _ready() -> void:
	ItemWeightedDict = WeightedDictionary.new()
	ItemWeightedDict.add_item("something", 100)
	ItemWeightedDict.add_item("other_thing", 100)
	ItemWeightedDict.add_item("rare_thing", 20)
	ItemWeightedDict.add_item("another_common", 100)
	ItemWeightedDict.add_item("dog collar", 50)
	ItemWeightedDict.add_item("cat collar", 50)


func _on_button_pressed():
	print(ItemWeightedDict.select_item())

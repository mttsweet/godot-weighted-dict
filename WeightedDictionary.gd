extends Node
class_name WeightedDictionary


var dictionary: Array[Dictionary]


func sum_weights():
	var sum = 0
	for x in dictionary:
		sum += x['original_weight']
	return sum


func add_item(item_id: String, weight: int):
	var new_item = {
					"item_id": item_id,
					"weighted_sum": sum_weights() + weight,
					"original_weight": weight
					}
	dictionary.append(new_item)


func del_item(item_id: String):
	dictionary = dictionary.filter(func(x): return x["item_id"] != item_id)


func select_item():
	var selectedInt = randi_range(0, sum_weights())
	var selectItem = dictionary.filter(
		func(n): return n["weighted_sum"] >= selectedInt)
	if selectItem.size() > 0:
		return selectItem[0]
	return null

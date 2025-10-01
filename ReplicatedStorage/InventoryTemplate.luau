local module = {}

module["Inventory"] = {} -- List

module.AddItem = function(itemName)
	table.insert(module["Inventory"], itemName)
end

module.RemoveItem = function(itemName)
	for i, v in pairs(module["Inventory"]) do
		if v == itemName then
			table.remove(module["Inventory"], i)
			break
		end
	end
end

module.GetAmountOf = function(itemName)
	local amount = 0
	for i, v in pairs(module["Inventory"]) do
		if v == itemName then
			amount += 1
		end
	end
	return amount
end

return module

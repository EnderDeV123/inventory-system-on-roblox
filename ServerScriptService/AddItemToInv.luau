local ReplicatedStorage = game:GetService("ReplicatedStorage")
local inventoryFolder = ReplicatedStorage:WaitForChild("PlrInventories")
local AddItemToInv = ReplicatedStorage:WaitForChild("AddItemToInv")

AddItemToInv.OnServerInvoke = function(plr, item)
	print("Added item:", item.Name)
	
	local plrInventory = require(inventoryFolder:FindFirstChild(tostring(plr.UserId)))
	
	plrInventory.AddItem(item.Name)
	
	item:Destroy()
	
	
	-- add to inventory logic
	return true -- must return something to unblock the client
end

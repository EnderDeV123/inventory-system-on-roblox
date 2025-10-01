local ReplicatedStorage = game:GetService("ReplicatedStorage")

local getInventoryRF = ReplicatedStorage:WaitForChild("GetPlrInventoryForGui")
local requestInv = ReplicatedStorage:WaitForChild("requestInv")
local plrInventoriesFolder = ReplicatedStorage:WaitForChild("PlrInventories")

-- Return the inventory list (plain table) to the client
getInventoryRF.OnServerInvoke = function(plr)
	local plrInventoryModule = plrInventoriesFolder:WaitForChild(plr.UserId)
	local plrInventory = require(plrInventoryModule)
	return plrInventory.Inventory
end

-- Remove an item from the inventory
requestInv.OnServerEvent:Connect(function(plr, itemName)
	local plrInventoryModule = plrInventoriesFolder:WaitForChild(plr.UserId)
	local plrInventory = require(plrInventoryModule)
	
	local givenItem = ReplicatedStorage:WaitForChild("itemTemplate"):FindFirstChild(itemName):Clone()
	givenItem.Parent = plr.Backpack

	plrInventory.RemoveItem(itemName)
	print("Removed "..itemName.." for "..plr.Name)
end)

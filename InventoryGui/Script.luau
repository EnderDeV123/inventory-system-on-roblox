local getPlrInventoryRF = script.Parent

local rs = game:GetService("ReplicatedStorage")
local plrInventoriesFolder = rs:WaitForChild("PlrInventories")

getPlrInventoryRF.OnServerInvoke = function(plr)
	
	local plrInventory = require(plrInventoriesFolder:WaitForChild(plr.UserId))
	
	return plrInventory
	
end
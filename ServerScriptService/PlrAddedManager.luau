local plrs = game:GetService("Players")
local rs = game:GetService("ReplicatedStorage")
local plrInventoriesFolder = rs:WaitForChild("PlrInventories")
local inventoryTemplateModule = plrInventoriesFolder:WaitForChild("InventoryTemplate")

plrs.PlayerAdded:Connect(function(plr)
	
	-- Create new module in plrInventories
	
	local plrInventoryModule = inventoryTemplateModule:Clone()
	
	plrInventoryModule.Name = plr.UserId
	
	plrInventoryModule.Parent = plrInventoriesFolder
	
	plrInventoryModule = require(plrInventoryModule)
	
	
	--plrInventoryModule.AddItem("Iron")
	--plrInventoryModule.AddItem("Iron")
	--plrInventoryModule.AddItem("Iron")
	--plrInventoryModule.AddItem("Gold")
	--plrInventoryModule.AddItem("Gold")
	--plrInventoryModule.AddItem("Gold")
	--plrInventoryModule.AddItem("Diamond")
	--plrInventoryModule.RemoveItem("Diamond")
	
	print(require(plrInventoriesFolder:WaitForChild(plr.UserId)))
	
	local ironAmount = plrInventoryModule.GetAmountOf("Iron")
	
	print("Iron amount: "..ironAmount)
	
end)
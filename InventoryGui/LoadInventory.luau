local inventoryScrollingFrame = script.Parent
local itemTemplate = inventoryScrollingFrame:WaitForChild("ItemTemplate")

local getPlrInventoryRF = script:WaitForChild("GetPlrInventory")

local plrs = game:GetService("Players")

local updateInv = game:GetService("ReplicatedStorage"):WaitForChild("updateInv")



local function cleanInventory()	
	
	for i, v in pairs(inventoryScrollingFrame:GetChildren()) do
		
		if v:IsA("TextButton") and v ~= itemTemplate then
			
			v:Destroy()
			
		end
		
	end
	
end

local function updateInventory()
	
	cleanInventory()
	
	local plrInventory = getPlrInventoryRF:InvokeServer()
	
	
	local function getAmountOf(itemName)

		local amount = 0

		for i, v in pairs(plrInventory["Inventory"]) do

			if v == itemName then

				amount += 1
				
			end

		end
		print(amount)
		
		return amount

	end
	
	for i, v in pairs(plrInventory["Inventory"]) do
		
		if not inventoryScrollingFrame:FindFirstChild(v) then
			
			local clonedTemplate = itemTemplate:Clone()
			clonedTemplate:FindFirstChild("ItemName").Text = v
			clonedTemplate.Name = v
			clonedTemplate.Visible = true
			clonedTemplate.Parent = inventoryScrollingFrame

			local amountLabel = clonedTemplate:FindFirstChild("Amount")

			local amountInInventory = getAmountOf(v)

			amountLabel.Text = "X"..tostring(amountInInventory)
			
		end		
		
	end
	
	
end

updateInventory()

updateInv.OnInvoke = function()
	updateInventory()
end


game:GetService("UserInputService").InputBegan:Connect(function(inp,proc)
	if proc then return end	
	
	if inp.KeyCode == Enum.KeyCode.E then
		if not inventoryScrollingFrame.Visible then
			inventoryScrollingFrame.Visible = true
			inventoryScrollingFrame.Parent.Frame.Visible = true
			inventoryScrollingFrame.Parent.Back.Visible = true
			inventoryScrollingFrame.Parent.Title.Visible = true
			updateInventory()
		else
			inventoryScrollingFrame.Visible = false
			inventoryScrollingFrame.Parent.Frame.Visible = false
			inventoryScrollingFrame.Parent.Back.Visible = false
			inventoryScrollingFrame.Parent.Title.Visible = false
		end
		
	end
end)

	





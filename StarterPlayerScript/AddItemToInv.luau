local uis = game:GetService("UserInputService")
local addToInv = game:GetService("ReplicatedStorage"):WaitForChild("AddItemToInv")
local updateInv = game:GetService("ReplicatedStorage"):WaitForChild("updateInv")
	
local plr = game:GetService("Players").LocalPlayer
local CurrentTool:Tool? = nil

plr.CharacterAdded:Connect(function(char)
	char.ChildAdded:Connect(function(child)
		if child:IsA("Tool") then
			CurrentTool = child
		end
	end)
end)

uis.InputBegan:Connect(function(inp, proc)
	if proc then return end
	if inp.KeyCode == Enum.KeyCode.F or inp.UserInputType == Enum.UserInputType.Touch then
		if CurrentTool then
			print(CurrentTool, "got")
			local success = addToInv:InvokeServer(CurrentTool)
			if success then
				print(CurrentTool, "sent")
				CurrentTool = nil
				updateInv:invoke()
			else
				warn("Server failed to add item")
			end
		end
	end
end)

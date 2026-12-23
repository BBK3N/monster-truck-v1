local clickDetector = script.Parent
local stove1 = workspace.Stove1
local stove2 = workspace.Stove2
local storage = game:GetService("ReplicatedStorage")
local plate1 = workspace.Plate1

clickDetector.MouseClick:Connect(function(player) -- Adds patty to the stove
	if stove1:GetAttribute("occupied") == false then
		stove1:SetAttribute("occupied",true)
		local patty = storage:WaitForChild("Ingredients"):WaitForChild("Patty")
		local cookedp = storage:WaitForChild("Ingredients"):WaitForChild("Cooked Patty")
		local copy = patty:Clone()
		copy.Parent = workspace
		copy:PivotTo(stove1.CFrame+Vector3.new(0,0.4,0))
		print("patty placed stove 1")
		task.wait(3)
		print("patty cooked")
		copy:Destroy()
		local cookedcopy = cookedp:Clone()
		local cookedclickDetector = cookedcopy.ClickDetector
		cookedcopy.Parent = workspace
		cookedcopy:PivotTo(stove1.CFrame+Vector3.new(0,0.4,0))
		local bunwpatty = storage:WaitForChild("Burger States"):WaitForChild("buns with patty")
		cookedclickDetector.MouseClick:Connect(function(player) -- Adds the patty to the burger
			cookedcopy:Destroy()
			local buns = plate1:FindFirstChild("buns")
			if buns then
				buns:Destroy()
				print("Old buns destroyed")
			else
				warn("could not find old buns")
			end
			local copy2 = bunwpatty:Clone()
			copy2.Parent = workspace
			copy2:PivotTo(plate1.CFrame+Vector3.new(0,0.5,0))
			print("patty placed")
		end)
	else if stove2:GetAttribute("occupied") == false then -- Adds patty to the non-occupied stove
			stove2:SetAttribute("occupied",true)
			local patty = storage:WaitForChild("Ingredients"):WaitForChild("Patty")
			local cookedp = storage:WaitForChild("Ingredients"):WaitForChild("Cooked Patty")
			local copy = patty:Clone()
			copy.Parent = workspace
			copy:PivotTo(stove2.CFrame+Vector3.new(0,0.4,0))
			print("patty placed stove 2")
			task.wait(3)
			print("patty cooked")
			copy:Destroy()
			local cookedcopy = cookedp:Clone()
			local cookedclickDetector = cookedcopy.ClickDetector
			cookedcopy.Parent = workspace
			cookedcopy:PivotTo(stove2.CFrame+Vector3.new(0,0.4,0))
			local bunwpatty = storage:WaitForChild("Burger States"):WaitForChild("buns with patty")
			cookedclickDetector.MouseClick:Connect(function(player)
				cookedcopy:Destroy()
				local buns = plate1:FindFirstChild("buns")
				if buns then
					buns:Destroy()
					print("Old buns destroyed")
				else
					warn("could not find old buns")
				end
				local copy2 = bunwpatty:Clone()
				copy2.Parent = workspace
				copy2:PivotTo(plate1.CFrame+Vector3.new(0,0.5,0))
				print("patty placed")
			end)
		end
	end
end)

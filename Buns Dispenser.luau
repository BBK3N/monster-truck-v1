-- Config
local clickDetector = script.Parent 
local plate = workspace.Plate1
local storage = game:GetService("ReplicatedStorage")
local bunswpatty = storage:WaitForChild("Burger States"):WaitForChild("buns with patty")
clickDetector.MouseClick:Connect(function(player) -- Adds buns to plate when clicked
	if plate:GetAttribute("BurgerState") == "Empty" then
		plate:SetAttribute("BurgerState", "Buns")
		local buns = storage:WaitForChild("Burger States"):WaitForChild("buns")
		local copy = buns:Clone()
		copy.Parent = plate
		copy:PivotTo(plate.CFrame+Vector3.new(0,0.4,0))
		print("buns placed")
	end
end)

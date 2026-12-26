-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script.Parent.Parent.Types)

return function(Model)
	Model:PivotTo(CFrame.new())
	local HumanoidRootPart = Model:FindFirstChild("HumanoidRootPart")
	
	if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
		Model.PrimaryPart = HumanoidRootPart
		HumanoidRootPart.Anchored = true
	end
	local Humanoid = Model:FindFirstChildOfClass("Humanoid")
	local Animator = if Humanoid then Humanoid:FindFirstChildOfClass("Animator") else nil
	
	if Humanoid and not Animator then
		local Animator1 = Instance.new("Animator")
		Animator1.Parent = Humanoid
		Animator = Animator1
	end
	return { model = Model, humanoid = Humanoid, animator = Animator }
end
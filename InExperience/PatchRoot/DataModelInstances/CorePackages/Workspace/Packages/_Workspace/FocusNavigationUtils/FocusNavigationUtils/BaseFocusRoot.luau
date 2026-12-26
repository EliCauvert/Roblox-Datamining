-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("FocusNavigationUtils").Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local Properties = {
	BackgroundTransparency = 1,
	SelectionGroup = true,
	Size = UDim2.fromScale(1, 1)
}
local SelectionBehaviorInfo = {
	SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
	SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
	SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
	SelectionBehaviorUp = Enum.SelectionBehavior.Stop
}

return ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: CryoModule (copy), Properties (copy), SelectionBehaviorInfo (copy), ReactModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Properties, p1.frameProps or {}, { ref = Ref })
	
	if p1.isIsolated then
		JoinResult = CryoModule.Dictionary.union(SelectionBehaviorInfo, JoinResult)
	end
	return ReactModule.createElement("Frame", JoinResult, p1.children)
end)
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement("UIGradient", {
		Rotation = if p1.fillDirection == Enum.FillDirection.Vertical then 90 else 0,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, if p1.top then 0 else 1),
			NumberSequenceKeypoint.new(0.5, if p1.top then 0 else 1),
			NumberSequenceKeypoint.new(0.50001, if p1.top then 1 else 0),
			NumberSequenceKeypoint.new(1, if p1.top then 1 else 0)
		})
	})
end
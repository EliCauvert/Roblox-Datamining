-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local Config = { size = UDim2.fromScale(1, 1) }

return function(p1)
	-- upvalues: CryoModule (copy), Config (copy), ReactModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Config, p1)
	
	return ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		Size = JoinResult.size,
		Position = JoinResult.position,
		AnchorPoint = JoinResult.anchorPoint,
		LayoutOrder = JoinResult.layoutOrder
	}, JoinResult.children)
end
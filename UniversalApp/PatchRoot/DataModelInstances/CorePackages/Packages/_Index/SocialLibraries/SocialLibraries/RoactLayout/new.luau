-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Roact = require(script:FindFirstAncestor("SocialLibraries").dependencies).Roact

return function(BlockLayout, p1)
	-- upvalues: Roact (copy)
	local Data = { blockLayout = BlockLayout }
	
	for LayoutOrder, Value in ipairs(p1 or {}) do
		Data[LayoutOrder .. "-block"] = Roact.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = Value.size,
			LayoutOrder = LayoutOrder
		}, { child = Value.element })
	end
	return Data
end
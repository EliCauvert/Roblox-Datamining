-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("Impressions").Parent.React)
local UseImpressionsTaggerModule = require(script.Parent.useImpressionsTagger)

return function(p1)
	-- upvalues: ReactModule (copy), UseImpressionsTaggerModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	UseImpressionsTaggerModule(UseRefResult, p1.impressionsTag, p1.impressionsIndex)
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		LayoutOrder = p1.impressionsIndex,
		ref = UseRefResult
	}, { ComponentWithImpressionsTag = p1.renderComponent() })
end
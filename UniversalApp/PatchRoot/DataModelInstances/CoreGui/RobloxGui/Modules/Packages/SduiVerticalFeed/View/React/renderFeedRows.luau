local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiEntryFrameModule = require(Parent.SduiPage.View.React.SduiEntryFrame)

return function(List)
	-- upvalues: TypedReactModule (copy), SduiEntryFrameModule (copy)
	local Elements = {}
	
	for _, Row in List do
		if Row.spacingAfter ~= nil then
			Elements[`{Row.key}_GapAfter`] = TypedReactModule.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, Row.spacingAfter),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = Row.layoutOrder + 1,
				[TypedReactModule.Tag] = `data-testid={Row.key}_GapAfter`
			})
		end
		Elements[Row.key] = TypedReactModule.createElement(SduiEntryFrameModule, { row = Row })
	end
	return Elements
end
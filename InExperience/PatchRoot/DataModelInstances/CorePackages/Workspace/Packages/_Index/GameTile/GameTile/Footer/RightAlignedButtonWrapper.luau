-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ReactModule = require(script:FindFirstAncestor("GameTile").Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy)
	if p1.Button then
		return ReactModule.createElement(ReactModule.Fragment, nil, {
			ListLayout = ReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = p1.Padding
			}),
			FooterContentWrapper = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				LayoutOrder = -1,
				Size = UDim2.new(1, 0, 1, 0)
			}, {
				ReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Shrink }),
				Content = p1.Content
			}),
			Button = p1.Button
		})
	else
		return p1.Content
	end
end
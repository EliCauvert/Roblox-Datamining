-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local CellLabelModule = require(script.Parent.CellLabel)
local ConstantsModule = require(script.Parent.Parent.Constants)

return function(p1)
	-- upvalues: RoactModule (copy), ConstantsModule (copy), CellLabelModule (copy)
	return RoactModule.createElement("Frame", {
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 20),
		AutomaticSize = if p1.autoHeight then Enum.AutomaticSize.Y else nil,
		LayoutOrder = p1.layoutOrder,
		BackgroundColor3 = ConstantsModule.Color.TextBoxGray
	}, {
		Accent = RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Size = UDim2.new(0, 2, 1, 0),
			BackgroundColor3 = ConstantsModule.Color.HighlightBlue
		}),
		Label = RoactModule.createElement(CellLabelModule, {
			text = p1.text,
			size = UDim2.new(1, -10, if p1.autoHeight then 0 else 1, 0),
			automaticSize = if p1.autoHeight then Enum.AutomaticSize.Y else nil,
			pos = UDim2.new(0, 10, 0, 0)
		})
	})
end
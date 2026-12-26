-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("Utils").Parent.Parent
local ReactModule = require(Parent.React)
local Flags = require(Parent.MarkdownCore).Flags

return function(Element, XOffset, LayoutOrder)
	-- upvalues: ReactModule (copy), Flags (copy)
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		key = tostring(LayoutOrder),
		LayoutOrder = LayoutOrder,
		Size = UDim2.fromOffset(XOffset, 0),
		AutomaticSize = Enum.AutomaticSize.Y
	}, if Flags.FFlagMarkdownTables or Flags.FFlagMarkdownTagFallbacks then Element else { Element = Element })
end
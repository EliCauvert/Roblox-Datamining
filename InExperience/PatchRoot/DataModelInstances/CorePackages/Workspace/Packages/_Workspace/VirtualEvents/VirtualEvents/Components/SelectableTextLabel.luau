-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local CryoModule = require(VirtualEvents.Parent.Cryo)
local ReactModule = require(VirtualEvents.Parent.React)
local UseStyleFunction = require(VirtualEvents.Parent.UIBlox).Core.Style.useStyle

return function(p1)
	-- upvalues: UseStyleFunction (copy), CryoModule (copy), ReactModule (copy)
	local BaseSize = UseStyleFunction().Font.BaseSize
	local ScaledRelativeMinSize = p1.fontStyle.RelativeMinSize * BaseSize
	local ScaledRelativeSize = p1.fontStyle.RelativeSize * BaseSize
	local JoinResult = CryoModule.Dictionary.join({
		BackgroundTransparency = 1,
		ClearTextOnFocus = false,
		TextEditable = false,
		ClipsDescendants = true,
		AutomaticSize = Enum.AutomaticSize.XY,
		Font = p1.fontStyle.Font,
		TextColor3 = p1.colorStyle.Color,
		TextTransparency = p1.colorStyle.Transparency,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top
	}, p1, {
		fontStyle = CryoModule.None,
		colorStyle = CryoModule.None
	})
	
	return ReactModule.createElement("TextBox", JoinResult, {
		TextSizeConstraint = ReactModule.createElement("UITextSizeConstraint", {
			MaxTextSize = ScaledRelativeSize,
			MinTextSize = ScaledRelativeMinSize
		})
	})
end
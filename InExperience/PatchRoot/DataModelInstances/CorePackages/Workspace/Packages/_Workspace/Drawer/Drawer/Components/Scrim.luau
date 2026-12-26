-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("Drawer").Parent
local ReactModule = require(Parent.React)
local UseTokensFunction = require(Parent.Foundation).Hooks.useTokens

return (ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy)
	return ReactModule.createElement("TextButton", {
		ref = Ref,
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = p1.transparencyBinding,
		BackgroundColor3 = UseTokensFunction().Color.Common.Scrim.Color3,
		ClipsDescendants = false,
		Text = "",
		AutoButtonColor = false,
		ZIndex = p1.zIndex,
		[ReactModule.Change.AbsoluteSize] = p1.onSizeChanged,
		[ReactModule.Event.Activated] = p1.onActivated,
		BorderSizePixel = 0,
		Modal = p1.isModal
	}, p1.children)
end))
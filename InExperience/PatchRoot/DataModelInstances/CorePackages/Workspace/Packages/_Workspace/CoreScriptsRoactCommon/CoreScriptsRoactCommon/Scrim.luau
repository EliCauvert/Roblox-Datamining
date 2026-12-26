-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens

return ReactModule.memo(ReactModule.forwardRef(function(p1, _)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy)
	return ReactModule.createElement(View, {
		tag = "size-full",
		backgroundStyle = UseTokensFunction().Color.Common.Scrim,
		Visible = p1 and p1.Visible,
		ZIndex = p1 and p1.ZIndex
	})
end))
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("BugReporting").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		Selectable = false,
		Active = true,
		BackgroundColor3 = UseTokensResult.Color.Common.Backdrop.Color3,
		BackgroundTransparency = UseTokensResult.Color.Common.Backdrop.Transparency,
		Size = UDim2.fromScale(1, 1)
	}, p1.children)
end
local Parent = script:FindFirstAncestor("BugReporting").Parent
local ReactModule = require(Parent.React)
local UseTokensFunction = require(Parent.Foundation).Hooks.useTokens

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
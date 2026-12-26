-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local FoundationModule = require(Parent.Foundation)
local ResponsiveModule = require(Parent.Responsive)
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(p1)
	-- upvalues: UseTokensFunction (copy), ResponsiveModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseLastInputResult = ResponsiveModule.useLastInput()
	local UseIsSpatialResult = ResponsiveModule.useIsSpatial()
	local NoUseIsSpatialResult: boolean = UseLastInputResult == ResponsiveModule.Input.Directional and not UseIsSpatialResult
	
	return {
		isVisible = p1 and not NoUseIsSpatialResult,
		height = UseTokensResult.Size.Size_700,
		bottomOffset = UseTokensResult.Gap.XXSmall,
		occupiedHeight = UseTokensResult.Size.Size_700 + UseTokensResult.Gap.XXSmall
	}
end
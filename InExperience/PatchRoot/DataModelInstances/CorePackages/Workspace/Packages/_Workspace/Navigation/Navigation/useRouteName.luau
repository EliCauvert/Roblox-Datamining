-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FFlagOptionalNavigation = require(script:FindFirstAncestor("Navigation").Parent.SharedFlags).FFlagOptionalNavigation
local UseNavigationModule = require(script.Parent.useNavigation)

return function()
	-- upvalues: UseNavigationModule (copy), FFlagOptionalNavigation (copy)
	local UseNavigationModuleResult = UseNavigationModule()
	
	return if FFlagOptionalNavigation and UseNavigationModuleResult == nil then nil else UseNavigationModuleResult.state.routeName
end
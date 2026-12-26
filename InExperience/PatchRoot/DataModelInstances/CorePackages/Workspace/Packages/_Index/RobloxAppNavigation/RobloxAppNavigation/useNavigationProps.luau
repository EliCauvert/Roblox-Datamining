-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local UseNavigationFunction = require(script:FindFirstAncestor("RobloxAppNavigation").Parent.Navigation).useNavigation
local _ = require(script.Parent.types)

return function(Callback)
	-- upvalues: UseNavigationFunction (copy)
	local UseNavigationResult = UseNavigationFunction()
	
	return Callback(UseNavigationResult.getParam("detail"), UseNavigationResult.getParam("extraProps", {}), UseNavigationResult)
end
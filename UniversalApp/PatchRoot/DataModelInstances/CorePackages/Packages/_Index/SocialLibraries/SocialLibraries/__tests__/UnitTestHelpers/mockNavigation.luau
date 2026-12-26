-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local DependenciesModule = require(script.Parent.Parent.Parent.dependencies)
local Roact = DependenciesModule.Roact
local RoactNavigation = DependenciesModule.RoactNavigation
local Data = {
	state = { routeName = "", key = "", params = {} },
	dispatch = function() end,
	goBack = function() end,
	addListener = function() end,
	isFocused = function() end,
	setParams = function() end,
	getParam = function() end
}

return function(Element)
	-- upvalues: Roact (copy), RoactNavigation (copy), Data (copy)
	return Roact.createElement(RoactNavigation.Provider, { value = Data }, { Element = Element })
end
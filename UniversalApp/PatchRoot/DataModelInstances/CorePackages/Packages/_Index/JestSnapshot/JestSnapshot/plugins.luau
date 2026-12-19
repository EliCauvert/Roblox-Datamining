local Parent = script.Parent
local Parent1 = Parent.Parent
local MockSerializerModule = require(Parent.mockSerializer)
local _ = require(Parent1.PrettyFormat)
local Plugins = require(Parent1.PrettyFormat).plugins
local List = {
	MockSerializerModule,
	Plugins.AsymmetricMatcher,
	Plugins.ReactElement,
	Plugins.ReactTestComponent,
	Plugins.RobloxInstance
}

return {
	addSerializer = function(p1)
		-- upvalues: List (copy)
		table.insert(List, 1, p1)
	end,
	getSerializers = function()
		-- upvalues: List (copy)
		return List
	end
}
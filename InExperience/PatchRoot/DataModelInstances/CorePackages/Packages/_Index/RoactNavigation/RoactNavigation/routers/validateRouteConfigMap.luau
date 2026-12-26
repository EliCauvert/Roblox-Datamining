-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script.Parent.Parent
local InvariantModule = require(Parent.utils.invariant)
local IsValidScreenComponentModule = require(Parent.utils.isValidScreenComponent)

local function getScreenComponent(p1) --[[ Line: 6 | Recovered 1 call inlined by the compiler ]]
	return if p1 then if type(p1) == "table" and p1.screen then p1.screen else p1 else nil
end

return function(List)
	-- upvalues: InvariantModule (copy), IsValidScreenComponentModule (copy), getScreenComponent (copy)
	InvariantModule(next(List) ~= nil, "Please specify at least one route when configuring a navigator.")
	
	for i, Value in List do
		local ScreenComponent = getScreenComponent(Value)
		local IsTable = type(Value) == "table"
		InvariantModule(IsValidScreenComponentModule(ScreenComponent) or IsTable and type(Value.getScreen) == "function", "The component for route '%s' must be a Roact component or table with 'getScreen'. For example:\n\nlocal MyScreen = require(script.Parent.MyScreen)\n...\n%s = MyScreen,\n}\n\nYou can also use a navigator:\n\nlocal MyNavigator = require(script.Parent.MyNavigator)\n...\n%s = MyNavigator,\n}", i, i, i)
		
		if IsTable then
			InvariantModule(Value.screen == nil or Value.getScreen == nil, "Route '%s' should declare a screen or a getScreen, not both.", i)
		end
	end
	return List
end
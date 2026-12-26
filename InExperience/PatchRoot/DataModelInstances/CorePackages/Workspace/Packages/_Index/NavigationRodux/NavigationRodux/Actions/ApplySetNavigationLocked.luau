-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("NavigationRodux").Parent
local MakeActionCreatorFunction = require(Parent.Rodux).makeActionCreator
local ArgCheckModule = require(Parent.ArgCheck)

return MakeActionCreatorFunction(script.Name, function(p1)
	-- upvalues: ArgCheckModule (copy)
	return { locked = ArgCheckModule.isType(p1, "boolean", "locked") }
end)
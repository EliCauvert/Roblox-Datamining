-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local Types = Parent.Types
local _ = require(Types.ReducerTypes)
local Parent1 = Parent.Parent
local _ = require(Types.ActionTypes)
local DashModule = require(Parent1.Dash)

return function(p1)
	-- upvalues: DashModule (copy)
	local T = {}
	DashModule.forEach(p1.responseBody.userContactIds, function(Key)
		-- upvalues: T (copy)
		T[Key] = {}
	end)
	
	return T
end
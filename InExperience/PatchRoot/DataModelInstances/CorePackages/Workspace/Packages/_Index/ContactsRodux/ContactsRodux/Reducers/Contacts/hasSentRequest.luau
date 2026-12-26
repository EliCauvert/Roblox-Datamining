-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local Types = Parent.Types
local RoduxModule = require(Parent1.Rodux)
local _ = require(Types.ReducerTypes)
local _ = require(Types.ActionTypes)
local RequestSent = require(Parent.Actions).RequestSent
local DashModule = require(Parent1.Dash)
local T = {}

return function(_)
	-- upvalues: RoduxModule (copy), T (copy), RequestSent (copy), DashModule (copy)
	return RoduxModule.createReducer(T, {
		[RequestSent.name] = function(p1, p2)
			-- upvalues: DashModule (upval)
			return DashModule.join(p1, { [p2.payload.id] = true })
		end
	})
end
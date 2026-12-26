-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local RoduxModule = require(script:FindFirstAncestor("ExpChatShared").Parent.Rodux)
local RaiseActionAsEventMiddlewareModule = require(script.Parent.RaiseActionAsEventMiddleware)
local ReducersModule = require(script.Parent.Reducers)

return function(p1)
	-- upvalues: RoduxModule (copy), ReducersModule (copy), RaiseActionAsEventMiddlewareModule (copy)
	return RoduxModule.Store.new(RoduxModule.combineReducers(ReducersModule), p1, {
		RoduxModule.thunkMiddleware,
		RaiseActionAsEventMiddlewareModule
	})
end
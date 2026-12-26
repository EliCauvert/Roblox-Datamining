-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local DependenciesModule = require(script.Parent.Parent.Parent.Parent.dependencies)
local Rodux = DependenciesModule.Rodux
local Dash = DependenciesModule.Dash
local Parent = script.Parent.Parent
local _ = require(Parent.AnalyticsTypes)
local SessionIdUpdatedModule = require(Parent.Actions.SessionIdUpdated)
local T = {}

return function(_)
	-- upvalues: Rodux (copy), T (copy), SessionIdUpdatedModule (copy), Dash (copy)
	return Rodux.createReducer(T, {
		[SessionIdUpdatedModule.name] = function(p1, p2)
			-- upvalues: Dash (upval), T (upval)
			return Dash.join(p1 or T, { [p2.payload.sessionKey] = p2.payload.sessionId })
		end
	})
end
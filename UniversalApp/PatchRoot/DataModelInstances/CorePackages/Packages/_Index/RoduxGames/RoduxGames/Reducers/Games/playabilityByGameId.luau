-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local RoduxGames = script:FindFirstAncestor("RoduxGames")
local Parent = RoduxGames.Parent
local RoduxModule = require(Parent.Rodux)
local DashModule = require(Parent.Dash)
local PlayabilityStatusModule = require(RoduxGames.Enums.PlayabilityStatus)
local T = {}

return function(p1)
	-- upvalues: RoduxModule (copy), T (copy), DashModule (copy), PlayabilityStatusModule (copy)
	return RoduxModule.createReducer(T, {
		[p1.networkingGames.GetExperiencesPlayabilityStatus.Succeeded.name] = function(p2, p3)
			-- upvalues: DashModule (upval), PlayabilityStatusModule (upval)
			return DashModule.reduce(p3.responseBody, function(p4, p5)
				-- upvalues: DashModule (upval), PlayabilityStatusModule (upval)
				return DashModule.join(p4, {
					[p5.universeId] = PlayabilityStatusModule.fromRawValue(p5.playabilityStatus)
				})
			end, p2)
		end
	})
end
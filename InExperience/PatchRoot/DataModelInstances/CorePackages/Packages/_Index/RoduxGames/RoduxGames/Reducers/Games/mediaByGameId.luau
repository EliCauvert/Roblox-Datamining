-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local RoduxGames = script:FindFirstAncestor("RoduxGames")
local Parent = RoduxGames.Parent
local RoduxModule = require(Parent.Rodux)
local DashModule = require(Parent.Dash)
local GameMediaModelModule = require(RoduxGames.Models.GameMediaModel)
local T = {}

return function(p1)
	-- upvalues: RoduxModule (copy), T (copy), DashModule (copy), GameMediaModelModule (copy)
	return RoduxModule.createReducer(T, {
		[p1.networkingGames.GetExperienceMedia.Succeeded.name] = function(p2, p3)
			-- upvalues: DashModule (upval), GameMediaModelModule (upval)
			return DashModule.join(p2, {
				[tostring(p3.ids[1])] = DashModule.map(p3.responseBody.data, function(p4)
					-- upvalues: GameMediaModelModule (upval)
					return GameMediaModelModule.format(p4)
				end)
			})
		end
	})
end
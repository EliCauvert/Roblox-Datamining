-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local RoduxGames = script:FindFirstAncestor("RoduxGames")
local Parent = RoduxGames.Parent
local RoduxModule = require(Parent.Rodux)
local DashModule = require(Parent.Dash)
local ProductModelModule = require(RoduxGames.Models.ProductModel)
local T = {}

return function(p1)
	-- upvalues: RoduxModule (copy), T (copy), DashModule (copy), ProductModelModule (copy)
	return RoduxModule.createReducer(T, {
		[p1.networkingGames.GetExperiencesProductInfo.Succeeded.name] = function(p2, p3)
			-- upvalues: DashModule (upval), ProductModelModule (upval)
			return DashModule.reduce(p3.responseBody.data, function(p4, p5)
				-- upvalues: DashModule (upval), ProductModelModule (upval)
				return DashModule.join(p4, {
					[tostring(p5.universeId)] = ProductModelModule.format(p5)
				})
			end, p2)
		end
	})
end
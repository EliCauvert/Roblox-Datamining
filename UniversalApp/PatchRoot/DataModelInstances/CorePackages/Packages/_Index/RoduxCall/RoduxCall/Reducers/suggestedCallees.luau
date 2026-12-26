-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local RoduxCall = script:FindFirstAncestor("RoduxCall")
local RoduxModule = require(RoduxCall.Parent.Rodux)
local SuggestedCalleeModel = require(RoduxCall.Models).SuggestedCalleeModel
local ClearSuggestedCallees = require(RoduxCall.Actions).ClearSuggestedCallees
local _ = require(script.Parent.Parent.roduxCallTypes)
local Config = { suggestedCallees = {} }

return function(p1)
	-- upvalues: RoduxModule (copy), Config (copy), SuggestedCalleeModel (copy), ClearSuggestedCallees (copy)
	return RoduxModule.createReducer(Config, {
		[p1.NetworkingCall.GetSuggestedCallees.Succeeded.name] = function(_, p2)
			-- upvalues: SuggestedCalleeModel (upval)
			local SuggestedCallees = {}
			
			for _, SuggestedCallee in ipairs(p2.responseBody.suggestedCallees) do
				assert(SuggestedCalleeModel.isValid(SuggestedCallee))
				SuggestedCallees[#SuggestedCallees + 1] = SuggestedCalleeModel.format(SuggestedCallee)
			end
			return { suggestedCallees = SuggestedCallees }
		end,
		[ClearSuggestedCallees.name] = function(_, _)
			-- upvalues: Config (upval)
			return Config
		end
	})
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ExperienceLoadingScript = script:FindFirstAncestor("ExperienceLoadingScript")
local RoduxModule = require(ExperienceLoadingScript.Parent.Rodux)

return RoduxModule.combineReducers({
	isSubjectToChinaPolicies = RoduxModule.createReducer(nil, {
		[require(ExperienceLoadingScript.Actions.SetIsSubjectToChinaPolicies).name] = function(_, p1)
			return p1.isSubjectToChinaPolicies
		end
	}),
	productInfo = RoduxModule.createReducer(nil, {
		[require(ExperienceLoadingScript.Actions.SetGameProductInfo).name] = function(_, p1)
			return p1.productInfo
		end
	}),
	gameIds = RoduxModule.createReducer(nil, {
		[require(ExperienceLoadingScript.Actions.SetUniverseId).name] = function(_, p1)
			return { universeId = p1.universeId, placeId = p1.placeId }
		end
	})
})
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local DependenciesModule = require(PYMKCarousel.dependencies)
local SocialCommon = DependenciesModule.SocialCommon
local RoduxUsers = DependenciesModule.RoduxUsers
local TransformOmniRecommendationsToActionsModule = require(script.Parent.transformOmniRecommendationsToActions)
local _ = require(PYMKCarousel.Common.OmniTypes)
local ContextualInfoTypes = SocialCommon.Enums.ContextualInfoTypes

local function v7(p1)
	-- upvalues: ContextualInfoTypes (copy), RoduxUsers (copy)
	return RoduxUsers.Actions.UserUpdated(if p1.contextType == ContextualInfoTypes.Contacts then {
		id = p1.ContactId or tostring(p1.userId),
		username = p1.ContactName or "",
		displayName = p1.ContactName or ""
	} else {
		id = tostring(p1.userId),
		username = p1.userName,
		displayName = p1.displayName
	})
end

return function(p1)
	-- upvalues: TransformOmniRecommendationsToActionsModule (copy), v7 (copy)
	return {
		AddContentMetadata = function(p2)
			return { p2 }
		end,
		AddOmniRecommendations = function(p2)
			-- upvalues: TransformOmniRecommendationsToActionsModule (upval), p1 (copy), v7 (upval)
			return TransformOmniRecommendationsToActionsModule(p2.recommendations or {}, p1, v7)
		end
	}
end
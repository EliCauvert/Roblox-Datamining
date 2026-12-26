-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("UserRelationshipModals").Parent.React)
local AnalyticsSetupModule = require(script.Parent.AnalyticsSetup)
local _ = require(script.Parent.RelationshipTypes)

return function(RelationshipType, p1, TargetUserId)
	-- upvalues: ReactModule (copy), AnalyticsSetupModule (copy)
	return (ReactModule.useMemo(function()
		-- upvalues: AnalyticsSetupModule (upval), RelationshipType (copy), TargetUserId (copy)
		return AnalyticsSetupModule({
			infoForAllEvents = {
				relationshipType = RelationshipType,
				targetUserId = TargetUserId
			}
		})
	end, { RelationshipType, p1, TargetUserId }))
end
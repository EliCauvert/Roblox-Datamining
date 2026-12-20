local CreatorTools = script:FindFirstAncestor("CreatorTools")
local _ = CreatorTools.Parent
local CreatorToolsRequestsModule = require(CreatorTools.Generated.CreatorToolsRequests)

local function decodeUniversePermissions(p1)
	-- upvalues: CreatorToolsRequestsModule (copy)
	local CheckGetUniversePermissionsResult, CheckGetUniversePermissionsResult2 = CreatorToolsRequestsModule.checkGetUniversePermissions(p1)
	assert(CheckGetUniversePermissionsResult, `Invalid universe permissions response: {tostring(CheckGetUniversePermissionsResult2)}`)
	local Permissions = p1.permissions
	
	return {
		canEdit = Permissions.canEdit == true,
		canEditOnBuild = Permissions.canEditOnBuild == true,
		canPublish = Permissions.canPublish == true,
		canMonetize = Permissions.canMonetize == true,
		canViewAnalytics = Permissions.canViewAnalytics == true,
		canPreview = Permissions.canPreview == true,
		canAdvertise = Permissions.canAdvertise == true,
		canViewOnCreatorHub = Permissions.canViewOnCreatorHub == true
	}
end

return {
	create = function(_)
		-- upvalues: decodeUniversePermissions (copy)
		return {
			fromResponse = function(p1, _)
				-- upvalues: decodeUniversePermissions (upval)
				return (decodeUniversePermissions(p1))
			end
		}
	end
}
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ViewerRelationshipUtilsModule = require(script.Parent.viewerRelationshipUtils)

return function(p1)
	-- upvalues: ViewerRelationshipUtilsModule (copy)
	local ViewerRelationshipFromProfileResponse = ViewerRelationshipUtilsModule.getViewerRelationshipFromProfileResponse(p1)
	
	return ViewerRelationshipUtilsModule.mapViewerRelationshipAndContextToAnalyticsFriendStatus(ViewerRelationshipFromProfileResponse, (ViewerRelationshipUtilsModule.getContextualInformationFromProfileResponse(p1)))
end
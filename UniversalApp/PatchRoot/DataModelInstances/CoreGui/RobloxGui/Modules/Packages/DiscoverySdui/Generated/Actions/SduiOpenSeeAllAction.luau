local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local OpenSeeAllModule = require(DiscoverySdui.Actions.openSeeAll)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), OpenSeeAllModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.OpenSeeAll
			}, p3.appPage)
			
			return
		end
		if ActionParams.collectionId == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing collectionId: nil",
				propName = "collectionId",
				name = SduiActionTypeModule.OpenSeeAll
			}, p3.appPage)
			
			return
		else
			return OpenSeeAllModule.handle(ActionParams, p2, p3, p4, p1)
		end
	end
}
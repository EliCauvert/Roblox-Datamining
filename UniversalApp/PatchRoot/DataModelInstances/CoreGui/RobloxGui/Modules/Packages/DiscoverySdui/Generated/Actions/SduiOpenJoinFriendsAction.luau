local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local OpenJoinFriendsModule = require(DiscoverySdui.Actions.openJoinFriends)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	skipDefaultActionReport = false,
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), OpenJoinFriendsModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.OpenJoinFriends
			}, p3.appPage)
			
			return
		end
		if ActionParams.placeId == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing placeId: nil",
				propName = "placeId",
				name = SduiActionTypeModule.OpenJoinFriends
			}, p3.appPage)
			
			return
		end
		if ActionParams.universeId == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing universeId: nil",
				propName = "universeId",
				name = SduiActionTypeModule.OpenJoinFriends
			}, p3.appPage)
			
			return
		else
			return OpenJoinFriendsModule.handle(ActionParams, p2, p3, p4, p1)
		end
	end
}
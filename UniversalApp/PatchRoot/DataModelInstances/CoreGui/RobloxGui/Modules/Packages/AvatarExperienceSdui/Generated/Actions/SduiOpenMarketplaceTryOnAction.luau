local AvatarExperienceSdui = script:FindFirstAncestor("AvatarExperienceSdui")
local Parent = AvatarExperienceSdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local OpenMarketplaceTryOnModule = require(AvatarExperienceSdui.Actions.openMarketplaceTryOn)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	skipDefaultActionReport = false,
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), OpenMarketplaceTryOnModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.OpenMarketplaceTryOn
			}, p3.appPage)
			
			return
		end
		if ActionParams.itemId == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing itemId: nil",
				propName = "itemId",
				name = SduiActionTypeModule.OpenMarketplaceTryOn
			}, p3.appPage)
			
			return
		else
			return OpenMarketplaceTryOnModule.handle(ActionParams, p2, p3, p4, p1)
		end
	end
}
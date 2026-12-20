local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local SetGameTileNotInterestedModule = require(DiscoverySdui.Actions.setGameTileNotInterested)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	skipDefaultActionReport = true,
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), SetGameTileNotInterestedModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.SetGameTileNotInterested
			}, p3.appPage)
			
			return
		end
		if typeof(ActionParams.universeId) ~= "string" or ActionParams.universeId == "" then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing or invalid actionParam: universeId",
				propName = "universeId",
				name = SduiActionTypeModule.SetGameTileNotInterested
			}, p3.appPage)
			
			return
		end
		if typeof(ActionParams.collectionId) == "string" and ActionParams.collectionId ~= "" then
			return SetGameTileNotInterestedModule.handle(ActionParams, p2, p3, p4, p1)
		else
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing or invalid actionParam: collectionId",
				propName = "collectionId",
				name = SduiActionTypeModule.SetGameTileNotInterested
			}, p3.appPage)
		end
	end
}
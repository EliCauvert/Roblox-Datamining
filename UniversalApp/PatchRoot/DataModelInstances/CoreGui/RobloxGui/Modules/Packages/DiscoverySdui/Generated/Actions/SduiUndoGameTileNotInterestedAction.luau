local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local UndoGameTileNotInterestedModule = require(DiscoverySdui.Actions.undoGameTileNotInterested)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	skipDefaultActionReport = true,
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), UndoGameTileNotInterestedModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.UndoGameTileNotInterested
			}, p3.appPage)
			
			return
		end
		if typeof(ActionParams.universeId) ~= "string" or ActionParams.universeId == "" then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing or invalid actionParam: universeId",
				propName = "universeId",
				name = SduiActionTypeModule.UndoGameTileNotInterested
			}, p3.appPage)
			
			return
		end
		if typeof(ActionParams.collectionId) == "string" and ActionParams.collectionId ~= "" then
			return UndoGameTileNotInterestedModule.handle(ActionParams, p2, p3, p4, p1)
		else
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing or invalid actionParam: collectionId",
				propName = "collectionId",
				name = SduiActionTypeModule.UndoGameTileNotInterested
			}, p3.appPage)
		end
	end
}
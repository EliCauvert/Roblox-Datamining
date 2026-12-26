-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local NavigateToEventDetailsFunction = require(Parent.VirtualEvents).navigateToEventDetails
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local FFlagLuaAppSduiEventDetailsEnabled = require(Parent.SharedFlags).FFlagLuaAppSduiEventDetailsEnabled
local FFlagSduiActionsInheritPageSource = require(Parent.SharedFlags).FFlagSduiActionsInheritPageSource
local GetActionTelemetryFieldValueFunction = SduiCoreSystemModule.getActionTelemetryFieldValue

return function(p1, p2, p3, _)
	-- upvalues: SduiErrorType (copy), FFlagSduiActionsInheritPageSource (copy), GetActionTelemetryFieldValueFunction (copy), FFlagLuaAppSduiEventDetailsEnabled (copy), NavigateToEventDetailsFunction (copy), AppPage (copy)
	local ActionParams = p1 and p1.actionParams or nil
	
	if ActionParams == nil then
		p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			name = "OpenEventDetails",
			message = "Missing actionParams"
		}, p3.appPage)
		
		return
	end
	assert(ActionParams, "actionParams must exist")
	local EventId = ActionParams.eventId
	
	if EventId == nil then
		p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			name = "OpenEventDetails",
			message = "Missing eventId",
			propName = "eventId"
		}, p3.appPage)
		
		return
	end
	local UniverseId = ActionParams.universeId or p2 and (p2.analyticsData and p2.analyticsData.universeId)
	local Channel = if FFlagSduiActionsInheritPageSource then GetActionTelemetryFieldValueFunction(p1, p2, "channel") else nil
	local Navigation = p3.dependencies.getNavigation()
	
	if FFlagLuaAppSduiEventDetailsEnabled then
		NavigateToEventDetailsFunction(Navigation, tostring(EventId), if UniverseId then tostring(UniverseId) else nil, if Channel == nil or Channel == "" then nil else tostring(Channel))
	else
		Navigation.navigate(AppPage.EventDetails, {
			extraProps = {
				currentTime = DateTime.now(),
				virtualEventId = tostring(EventId)
			}
		})
	end
end
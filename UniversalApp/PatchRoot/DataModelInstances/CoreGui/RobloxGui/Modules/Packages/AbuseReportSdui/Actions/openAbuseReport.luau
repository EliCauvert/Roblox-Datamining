local Parent = script:FindFirstAncestor("AbuseReportSdui").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

local function _(p1, Message)
	-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy)
	p1.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
		name = SduiActionTypeModule.OpenAbuseReport,
		message = Message
	}, p1.appPage)
end

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), RuntimeHostModule (copy)
		if p1.abuseVector == "group_announcement" then
			if p1.targetId == "" then
				p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
					message = "Group announcement reports require a nonempty targetId",
					name = SduiActionTypeModule.OpenAbuseReport
				}, p2.appPage)
				
				return
			end
			if p1.groupId == nil or p1.groupId == "" then
				p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
					message = "Group announcement reports require a nonempty groupId",
					name = SduiActionTypeModule.OpenAbuseReport
				}, p2.appPage)
				
				return
			end
		end
		RuntimeHostModule.getRuntimeHost().showDialog({
			route = "PortPlaceholder",
			routeParameters = { surface = "DynamicAbuseReport" }
		})
	end
}
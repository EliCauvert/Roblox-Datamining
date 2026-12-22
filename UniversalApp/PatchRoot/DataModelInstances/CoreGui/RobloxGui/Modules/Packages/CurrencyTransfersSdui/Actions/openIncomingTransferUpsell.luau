local Parent = script:FindFirstAncestor("CurrencyTransfersSdui").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

local function parseTransferRequestIdFromUrl(Text: string)
	local FoundAt: number? = string.find(string.lower(Text), "transferrequestid=", 1, true)
	
	if FoundAt == nil then
		return nil
	else
		local Segment = string.sub(Text, FoundAt + 18)
		local FoundAt1: number? = string.find(Segment, "&", 1, true)
		local Segment1: string = if FoundAt1 == nil then Segment else string.sub(Segment, 1, FoundAt1 - 1)
		
		return if Segment1 == "" then nil else Segment1
	end
end

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: parseTransferRequestIdFromUrl (copy), SduiErrorType (copy), SduiActionTypeModule (copy), RuntimeHostModule (copy)
		local Logger = p2.dependencies.logger
		
		if parseTransferRequestIdFromUrl(p1.url or "") == nil then
			Logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Invalid or missing transferrequestid in url",
				propName = "url",
				name = SduiActionTypeModule.OpenIncomingTransferUpsell
			}, p2.appPage)
			
			return
		end
		if p1.promptType == nil then
			Logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "promptType",
				name = SduiActionTypeModule.OpenIncomingTransferUpsell,
				message = `Invalid or missing promptType: {p1.promptType}`
			}, p2.appPage)
			
			return
		else
			RuntimeHostModule.getRuntimeHost().showDialog({
				route = "PortPlaceholder",
				routeParameters = { surface = "TransferRobuxFlow" }
			})
		end
	end
}
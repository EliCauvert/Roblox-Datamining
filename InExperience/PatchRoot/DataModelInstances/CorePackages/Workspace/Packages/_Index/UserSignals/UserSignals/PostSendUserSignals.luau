local HttpService = game:GetService("HttpService")
local SessionService = game:GetService("SessionService")
local UserSignals = script:FindFirstAncestor("UserSignals")
local Parent = UserSignals.Parent
local SessionType = require(Parent.RobloxAppSessionization).SessionType
local _ = require(Parent.RobloxAppEnums)
local Url = require(Parent.Http).Url
local _ = require(UserSignals.UserSignalTypes)
local FFlagLuaAppAddSessionIdToUserSignals = require(Parent.SharedFlags).FFlagLuaAppAddSessionIdToUserSignals

return function(Callback, List)
	-- upvalues: FFlagLuaAppAddSessionIdToUserSignals (copy), SessionService (copy), SessionType (copy), Url (copy), HttpService (copy)
	local Metadata = if FFlagLuaAppAddSessionIdToUserSignals then SessionService:GetMetadata(SessionType.StructuralIdentifier.HomePageSessionInfo, SessionType.Metadata.HomePageSessionInfo.OmniSessionId) else nil
	local Text = tostring(DateTime.now().UnixTimestampMillis)
	local UserSignalEvents = {}
	
	for _, value in List do
		table.insert(UserSignalEvents, {
			signalValue = value.signalValue,
			timestampMs = Text,
			signalValueType = value.signalValueType,
			signalEntity = value.signalEntity,
			signalType = value.signalType,
			omniSessionId = Metadata
		})
	end
	return Callback(string.format("%suser-signal-http-gateway/v1/user-signal/ingest", Url.APIS_URL), "POST", {
		postBody = HttpService:JSONEncode({ userSignalEvents = UserSignalEvents })
	})
end
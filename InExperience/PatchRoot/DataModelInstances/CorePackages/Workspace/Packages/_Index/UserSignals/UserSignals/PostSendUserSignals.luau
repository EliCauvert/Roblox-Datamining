-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local HttpService = game:GetService("HttpService")
local SessionService = game:GetService("SessionService")
local UserSignals = script:FindFirstAncestor("UserSignals")
local Parent = UserSignals.Parent
local SessionType = require(Parent.RobloxAppSessionization).SessionType
local HttpModule = require(Parent.Http)
local _ = require(Parent.RobloxAppEnums)
local Url = HttpModule.Url
local _ = require(UserSignals.UserSignalTypes)
local FFlagLuaAppAddSessionIdToUserSignals = require(Parent.SharedFlags).FFlagLuaAppAddSessionIdToUserSignals

return function(Callback, List)
	-- upvalues: FFlagLuaAppAddSessionIdToUserSignals (copy), SessionService (copy), SessionType (copy), Url (copy), HttpService (copy)
	local Metadata = if FFlagLuaAppAddSessionIdToUserSignals then SessionService:GetMetadata(SessionType.StructuralIdentifier.HomePageSessionInfo, SessionType.Metadata.HomePageSessionInfo.OmniSessionId) else nil
	local Text = tostring(DateTime.now().UnixTimestampMillis)
	local UserSignalEvents = {}
	
	for _, Value in List do
		table.insert(UserSignalEvents, {
			signalValue = Value.signalValue,
			timestampMs = Text,
			signalValueType = Value.signalValueType,
			signalEntity = Value.signalEntity,
			signalType = Value.signalType,
			omniSessionId = Metadata
		})
	end
	return Callback(string.format("%suser-signal-http-gateway/v1/user-signal/ingest", Url.APIS_URL), "POST", {
		postBody = HttpService:JSONEncode({ userSignalEvents = UserSignalEvents })
	})
end
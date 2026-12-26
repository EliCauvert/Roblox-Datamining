-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local HttpService = game:GetService("HttpService")
local SessionService = game:GetService("SessionService")
local UserSignals = script:FindFirstAncestor("UserSignals")
local Parent = UserSignals.Parent
local SessionType = require(Parent.RobloxAppSessionization).SessionType
local HttpModule = require(Parent.Http)
local _ = require(Parent.RobloxAppEnums)
local Url = HttpModule.Url
local _ = require(UserSignals.UserSignalTypes)
local PostSendUserSignalsModule = require(UserSignals.PostSendUserSignals)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagLuaAppAddSessionIdToUserSignals = SharedFlagsModule.FFlagLuaAppAddSessionIdToUserSignals
local FFlagLuaAppSupportInterestTagCatcher = SharedFlagsModule.FFlagLuaAppSupportInterestTagCatcher

return function(Callback, SignalValue, SignalEntity, SignalValueType, SignalType)
	-- upvalues: FFlagLuaAppSupportInterestTagCatcher (copy), PostSendUserSignalsModule (copy), FFlagLuaAppAddSessionIdToUserSignals (copy), SessionService (copy), SessionType (copy), Url (copy), HttpService (copy)
	if FFlagLuaAppSupportInterestTagCatcher then
		return PostSendUserSignalsModule(Callback, {
			{
				signalValue = SignalValue,
				signalEntity = SignalEntity,
				signalValueType = SignalValueType,
				signalType = SignalType
			}
		})
	else
		local Metadata = if FFlagLuaAppAddSessionIdToUserSignals then SessionService:GetMetadata(SessionType.StructuralIdentifier.HomePageSessionInfo, SessionType.Metadata.HomePageSessionInfo.OmniSessionId) else nil
		
		return Callback(string.format("%suser-signal-http-gateway/v1/user-signal/ingest", Url.APIS_URL), "POST", {
			postBody = HttpService:JSONEncode({
				userSignalEvents = {
					{
						signalValue = SignalValue,
						timestampMs = tostring(DateTime.now().UnixTimestampMillis),
						signalValueType = SignalValueType,
						signalEntity = SignalEntity,
						signalType = SignalType,
						omniSessionId = if FFlagLuaAppAddSessionIdToUserSignals then Metadata else nil
					}
				}
			})
		})
	end
end
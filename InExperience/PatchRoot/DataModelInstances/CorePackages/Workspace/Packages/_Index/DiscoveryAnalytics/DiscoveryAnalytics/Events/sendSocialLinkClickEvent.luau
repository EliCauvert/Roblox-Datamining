-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local FlaggedMutedErrorFunction = require(Parent.Loggers).flaggedMutedError
local TModule = require(Parent.t)
local SocialLinkClickTelemetryThrottlePermyriad = if require(Parent.SharedFlags).FFlagLuaAppAddSocialLinkClickTelemetryToEdp then game:DefineFastInt("SocialLinkClickTelemetryThrottlePermyriad", 0) else nil
local StrictInterfaceResult = TModule.strictInterface({
	assignment_id = TModule.number,
	assignment_type = TModule.string,
	social_link_type = TModule.string,
	social_link_url = TModule.string,
	social_link_display_type = TModule.string
})
local Data = {
	eventName = "socialLinkClickEvent",
	description = "Event fired from the client every time a social link is clicked",
	links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/usercommunities/social_link_click_event.proto",
	backends = { "EventIngest" },
	throttlingPercentage = SocialLinkClickTelemetryThrottlePermyriad,
	lastUpdated = { 25, 12, 9 }
}

return function(CustomFields)
	-- upvalues: StrictInterfaceResult (copy), FlaggedMutedErrorFunction (copy), TelemetryService (copy), Data (copy)
	local StrictInterfaceResultResult, StrictInterfaceResultResult2 = StrictInterfaceResult(CustomFields)
	
	if not StrictInterfaceResultResult then
		FlaggedMutedErrorFunction("SocialLinkClickEventInterface", StrictInterfaceResultResult2)
	end
	TelemetryService:LogEvent(Data, {
		standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo },
		customFields = CustomFields
	})
end
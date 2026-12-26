-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local TelemetryService = game:GetService("TelemetryService")
local CryoModule = require(Parent.Cryo)
local ConstantsModule = require(EditProfile.Common.Constants)
local TelemetryEventType = {
	EditProfileOpened = "EditProfileOpened",
	DisplayNameModalOpened = "DisplayNameModalOpened",
	DisplayNameModalLoaded = "DisplayNameModalLoaded",
	DisplayNameSaved = "DisplayNameSaved",
	DisplayNameTooShort = "DisplayNameTooShort",
	FilteredDisplayName = "FilteredDisplayName",
	EditUsernameOpened = "EditUsernameOpened",
	UsernameSaved = "UsernameSaved",
	DescriptionPINBlocked = "DescriptionPINBlocked",
	OpenAvatarMarketplace = "OpenAvatarMarketplace"
}
local Data = {
	eventName = "EditProfileEvent",
	description = "Event to track edit profile",
	links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/edit_profile/lua_edit_profile_button_events.proto",
	lastUpdated = { 2025, 1, 20 },
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("EditProfileThrottleHundredthsPercent", 10000)
}

local function sendAnalyticsEvent(p1, p2)
	-- upvalues: CryoModule (copy), TelemetryService (copy), Data (copy)
	TelemetryService:LogEvent(Data, {
		customFields = CryoModule.Dictionary.join(p1 or {}, p2),
		standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo }
	})
end

return {
	TelemetryEventType = TelemetryEventType,
	sendEditProfileOpened = function()
		-- upvalues: sendAnalyticsEvent (copy), TelemetryEventType (copy)
		sendAnalyticsEvent({ page = "EditProfilePage" }, { sub_event_type = TelemetryEventType.EditProfileOpened })
	end,
	sendDisplayNameModalOpened = function()
		-- upvalues: sendAnalyticsEvent (copy), TelemetryEventType (copy)
		sendAnalyticsEvent({ btn = "openEditDisplayName" }, {
			sub_event_type = TelemetryEventType.DisplayNameModalOpened
		})
	end,
	sendDisplayNameModalLoaded = function(StatValue)
		-- upvalues: sendAnalyticsEvent (copy), TelemetryEventType (copy)
		sendAnalyticsEvent({ page = "EditDisplayNameModal", statValue = StatValue }, {
			sub_event_type = TelemetryEventType.DisplayNameModalLoaded,
			statValue = StatValue
		})
	end,
	sendDisplayNameSaved = function(DisplayName, StatValue)
		-- upvalues: sendAnalyticsEvent (copy), TelemetryEventType (copy)
		sendAnalyticsEvent({
			btn = "saveDisplayName",
			displayName = DisplayName,
			statValue = StatValue
		}, {
			sub_event_type = TelemetryEventType.DisplayNameSaved,
			displayName = DisplayName,
			statValue = StatValue
		})
	end,
	sendDisplayNameTooShort = function(DisplayName)
		-- upvalues: sendAnalyticsEvent (copy), TelemetryEventType (copy)
		sendAnalyticsEvent({ displayName = DisplayName }, {
			sub_event_type = TelemetryEventType.DisplayNameTooShort,
			displayName = DisplayName
		})
	end,
	sendFilteredDisplayName = function(DisplayName)
		-- upvalues: sendAnalyticsEvent (copy), TelemetryEventType (copy)
		sendAnalyticsEvent({ displayName = DisplayName }, {
			sub_event_type = TelemetryEventType.FilteredDisplayName,
			displayName = DisplayName
		})
	end,
	sendEditUsernameOpened = function()
		-- upvalues: sendAnalyticsEvent (copy), TelemetryEventType (copy)
		sendAnalyticsEvent({ btn = "openEditUsername" }, { sub_event_type = TelemetryEventType.EditUsernameOpened })
	end,
	sendUsernameSaved = function(StatValue)
		-- upvalues: sendAnalyticsEvent (copy), TelemetryEventType (copy)
		sendAnalyticsEvent({ statValue = StatValue }, {
			sub_event_type = TelemetryEventType.UsernameSaved,
			statValue = StatValue
		})
	end,
	sendOpenAvatarMarketplace = function()
		-- upvalues: sendAnalyticsEvent (copy), TelemetryEventType (copy)
		sendAnalyticsEvent({ btn = "openAvatarMarketplace" }, {
			sub_event_type = TelemetryEventType.OpenAvatarMarketplace
		})
	end,
	sendError = function(PinLocked)
		-- upvalues: ConstantsModule (copy), sendAnalyticsEvent (copy), TelemetryEventType (copy)
		if PinLocked == ConstantsModule.DescriptionErrorCodes.PinLocked then
			sendAnalyticsEvent(nil, {
				sub_event_type = TelemetryEventType.DescriptionPINBlocked
			})
		end
	end
}
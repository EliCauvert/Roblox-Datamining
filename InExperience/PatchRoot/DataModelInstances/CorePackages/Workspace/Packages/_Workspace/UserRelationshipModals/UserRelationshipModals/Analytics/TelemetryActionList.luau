-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local SocialLuaAnalyticsModule = require(script:FindFirstAncestor("UserRelationshipModals").Parent.SocialLuaAnalytics)
local SupportedTelemetryBackends = SocialLuaAnalyticsModule.Analytics.Enums.SupportedTelemetryBackends
local EventTypes = SocialLuaAnalyticsModule.Analytics.Enums.EventTypes
local Contexts = SocialLuaAnalyticsModule.Analytics.Enums.Contexts
local EventNamesModule = require(script.Parent.EventNames)

return {
	defaults = {
		links = "",
		throttlingThousandths = game:DefineFastInt("UserRelationshipModalsAnalyticsThrottlingThousandths", 10000)
	},
	[EventNamesModule.ModalSeen] = {
		description = "Userrelationshipsmodal was opened",
		lastUpdated = { 26, 4, 16 },
		backendsList = {
			{ type = SupportedTelemetryBackends.RobloxTelemetryCounter },
			{
				type = SupportedTelemetryBackends.EventIngest,
				overrideName = function()
					-- upvalues: EventTypes (copy)
					return EventTypes.UserSeen
				end,
				staticCustomFields = {
					eventContext = Contexts.UserRelationshipModals,
					placeId = game.PlaceId
				}
			}
		}
	},
	[EventNamesModule.ModalClosed] = {
		description = "User-relationship-modal was closed without changing the user relationship",
		lastUpdated = { 26, 4, 16 },
		backendsList = {
			{ type = SupportedTelemetryBackends.RobloxTelemetryCounter },
			{
				type = SupportedTelemetryBackends.EventIngest,
				overrideName = function()
					-- upvalues: EventTypes (copy)
					return EventTypes.ButtonClick
				end,
				staticCustomFields = {
					btn = "Close",
					eventContext = Contexts.UserRelationshipModals,
					placeId = game.PlaceId
				}
			}
		}
	},
	[EventNamesModule.CreateActionPressed] = {
		description = "User pressed on the create action button on a user-relationship-modal",
		lastUpdated = { 26, 4, 16 },
		backendsList = {
			{ type = SupportedTelemetryBackends.RobloxTelemetryCounter },
			{
				type = SupportedTelemetryBackends.EventIngest,
				overrideName = function()
					-- upvalues: EventTypes (copy)
					return EventTypes.ButtonClick
				end,
				staticCustomFields = {
					btn = "Create",
					eventContext = Contexts.UserRelationshipModals,
					placeId = game.PlaceId
				}
			}
		}
	}
}
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local FFlagFriendsCallingClientGateDEV = require(Parent.SharedFlags).FFlagFriendsCallingClientGate_DEV
local FFlagFriendsCallingDebugTraceLuaModule = require(Parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local LogFriendsCallingTelemetryModule = require(Parent.FriendsCalling.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEventModule = require(Parent.FriendsCalling.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventTypeModule = require(Parent.FriendsCalling.FriendsCallingTelemetryEventType)
local StartCallModule = require(Parent.FriendsCalling.startCall)
local FriendsCallingTelemetrySurfaceModule = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)
local NewResult = require(Parent.Loggers).Logger:new(script.Name)
local ButtonVariant = require(Parent.Foundation).Enums.ButtonVariant
local EnumsModule = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Components.CTARow.Types)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = EnumsModule.ProfileTypes
local FFlagProfileUseFriendsCallingStartCallModule = require(ProfilePlatform.Flags.FFlagProfileUseFriendsCallingStartCall)

return {
	[EnumsModule.ProfileActions.Call] = if FFlagFriendsCallingClientGateDEV then function(p1)
		-- upvalues: ButtonVariant (copy), ProfileTypes (copy), EnumsModule (copy), EventNamesModule (copy), FFlagProfileUseFriendsCallingStartCallModule (copy), StartCallModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy), NewResult (copy)
		return {
			text = "Call",
			variant = ButtonVariant.Standard,
			isDisabled = p1.isCallButtonDisabled,
			onActivated = {
				[ProfileTypes.User] = function()
					-- upvalues: p1 (copy), EnumsModule (upval), EventNamesModule (upval), FFlagProfileUseFriendsCallingStartCallModule (upval), StartCallModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), NewResult (upval)
					if p1.buttonSurface == EnumsModule.ButtonSurface.ContextualMenu then
						p1.analytics.fireAnalyticsEvent(EventNamesModule.ContextualMenuButtonCall, { buttonSurface = p1.buttonSurface })
					else
						p1.analytics.fireAnalyticsEvent(EventNamesModule.CTAButtonCall, { buttonSurface = p1.buttonSurface })
					end
					if FFlagProfileUseFriendsCallingStartCallModule then
						StartCallModule({ participantIds = { (tonumber(p1.profileId)) } }, FriendsCallingTelemetrySurfaceModule.Profile, { buttonSurface = p1.buttonSurface })
						
						return
					end
					local FriendsCallingService = p1.friendsCallingService or game:GetService("FriendsCallingService")
					
					if FFlagFriendsCallingDebugTraceLuaModule then
						LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.Profile, FriendsCallingTelemetryEventModule.UserStartCall, FriendsCallingTelemetryEventTypeModule.UserAction, nil, { buttonSurface = p1.buttonSurface })
					end
					local Success, Result = pcall(function()
						-- upvalues: FriendsCallingService (copy), p1 (upval)
						FriendsCallingService:StartCall({ participantIds = { (tonumber(p1.profileId)) } })
					end)
					
					if not Success then
						if FFlagFriendsCallingDebugTraceLuaModule then
							LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.Profile, FriendsCallingTelemetryEventModule.UserStartCallFailed, FriendsCallingTelemetryEventTypeModule.Error, nil, {
								buttonSurface = p1.buttonSurface,
								error = tostring(Result)
							})
						end
						NewResult:debug("FriendsCallingService:StartCall failed: {}", Result)
					end
				end
			}
		}
	end else nil
}
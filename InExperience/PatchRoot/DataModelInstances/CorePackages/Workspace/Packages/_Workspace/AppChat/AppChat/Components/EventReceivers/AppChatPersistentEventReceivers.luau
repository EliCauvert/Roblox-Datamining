-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local AppChatAccountSettingsEventReceiverModule = require(script.Parent.AppChatAccountSettingsEventReceiver)
local AppChatInterventionEventReceiverModule = require(script.Parent.AppChatInterventionEventReceiver)
local AppChatThirdPartySettingsEventReceiverModule = require(script.Parent.AppChatThirdPartySettingsEventReceiver)
local AppChatNotificationEventReceiverModule = require(script.Parent.AppChatNotificationEventReceiver)
local AppChatRemoveThirdPartyRestrictionModule = require(script.Parent.AppChatRemoveThirdPartyRestriction)
local FFlagAppChatFriendsTabIxpEnabledModule = require(AppChat.Flags.FFlagAppChatFriendsTabIxpEnabled)
local FriendsChatExperimentExposureEventReceiverModule = nil

local function getFriendsChatExperimentExposureEventReceiver() --[[ Line: 15 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FriendsChatExperimentExposureEventReceiverModule (ref)
	if FriendsChatExperimentExposureEventReceiverModule == nil then
		FriendsChatExperimentExposureEventReceiverModule = require(script.Parent.FriendsChatExperimentExposureEventReceiver)
	end
	return FriendsChatExperimentExposureEventReceiverModule
end

local FFlagEnableShareSheet = require(Parent.SharedFlags).FFlagEnableShareSheet
local ExternalChatMessageSenderRegistrationModule = if FFlagEnableShareSheet then require(script.Parent.ExternalChatMessageSenderRegistration) else nil
local FFlagFriendsCallingClientGateDev = require(Parent.SharedFlags).FFlagFriendsCallingClientGate_DEV
local FFlagAppChatEphemeralSessionCoordinatorModule = require(AppChat.Flags.FFlagAppChatEphemeralSessionCoordinator)
local FFlagFriendsCallingCallPipModule = require(Parent.FriendsCalling.FFlagFriendsCallingCallPip)
local EphemeralSessionCoordinatorModule = if FFlagAppChatEphemeralSessionCoordinatorModule and FFlagFriendsCallingClientGateDev and FFlagFriendsCallingCallPipModule then require(Parent.EphemeralSessionCoordinator.EphemeralSessionCoordinator) else nil
local ThirdPartyUserService = game:GetService("ThirdPartyUserService")

return function(p1)
	-- upvalues: ReactModule (copy), AppChatAccountSettingsEventReceiverModule (copy), AppChatInterventionEventReceiverModule (copy), ThirdPartyUserService (copy), AppChatThirdPartySettingsEventReceiverModule (copy), AppChatRemoveThirdPartyRestrictionModule (copy), AppChatNotificationEventReceiverModule (copy), FFlagAppChatFriendsTabIxpEnabledModule (copy), FriendsChatExperimentExposureEventReceiverModule (ref), FFlagEnableShareSheet (copy), ExternalChatMessageSenderRegistrationModule (copy), FFlagAppChatEphemeralSessionCoordinatorModule (copy), FFlagFriendsCallingClientGateDev (copy), FFlagFriendsCallingCallPipModule (copy), EphemeralSessionCoordinatorModule (copy), getFriendsChatExperimentExposureEventReceiver (copy)
	local CreateElementFunction1 = ReactModule.createElement
	local Fragment = ReactModule.Fragment
	local v1 = nil
	local Data = {
		accountSettings = ReactModule.createElement(AppChatAccountSettingsEventReceiverModule, { isInExperience = p1.isInExperience }),
		intervention = ReactModule.createElement(AppChatInterventionEventReceiverModule, {}),
		thirdPartySettings = ReactModule.createElement(if ThirdPartyUserService == nil or not ThirdPartyUserService:IsChatRestrictionSupported() then AppChatRemoveThirdPartyRestrictionModule else AppChatThirdPartySettingsEventReceiverModule),
		notification = ReactModule.createElement(AppChatNotificationEventReceiverModule, { isInExperience = p1.isInExperience })
	}
	local FriendsChatExperimentExposure = nil
	
	if FFlagAppChatFriendsTabIxpEnabledModule and p1.isInExperience then
		local CreateElementFunction = ReactModule.createElement
		FriendsChatExperimentExposure = CreateElementFunction(getFriendsChatExperimentExposureEventReceiver())
	else
		FriendsChatExperimentExposure = nil
	end
	Data.friendsChatExperimentExposure = FriendsChatExperimentExposure
	Data.externalChatMessageSenderRegistration = if FFlagEnableShareSheet then ReactModule.createElement(ExternalChatMessageSenderRegistrationModule, { isInExperience = p1.isInExperience }) else nil
	Data.ephemeralSessionCoordinator = if FFlagAppChatEphemeralSessionCoordinatorModule and FFlagFriendsCallingClientGateDev and FFlagFriendsCallingCallPipModule then ReactModule.createElement(EphemeralSessionCoordinatorModule) else nil
	
	return CreateElementFunction1(Fragment, v1, Data)
end
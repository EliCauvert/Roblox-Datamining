-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local CallActionModule = require(script.CallAction)
local PlayExperienceActionModule = require(script.PlayExperienceAction)
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local _ = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Components.CTARow.Types)
local SupportedProfileTypesModule = require(script.SupportedProfileTypes)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagFriendsCallingClientGateDev = SharedFlagsModule.FFlagFriendsCallingClientGate_DEV
local FFlagJoinabilityCTARefactor = SharedFlagsModule.FFlagJoinabilityCTARefactor
local FFlagDisableProfilePlayExperienceActionModule = require(ProfilePlatform.Flags.FFlagDisableProfilePlayExperienceAction)
local T = {}
local List = {
	require(script.AcceptFriendRequestActions), require(script.AddFriendActions),
	require(script.BlockActions), require(script.ChatAction),
	require(script.CommunityActions), require(script.CurrencyTransferAction),
	require(script.EditAliasAction), require(script.EditAppearanceActions),
	require(script.EditProfileAction), require(script.FollowActions),
	require(script.IgnoreFriendRequestAction),
	require(script.JoinExperienceAction),
	require(script.PendingFriendRequestAction), require(script.QrCodeAction),
	require(script.ReportAction), require(script.ShareProfileAction),
	require(script.TradeItemsAction), require(script.TrustedConnectionActions),
	require(script.UnfriendAction), require(script.UnlockChatAction),
	require(script.ViewAboutAction), (require(script.ViewPlatformProfileAction))
}

if FFlagFriendsCallingClientGateDev then
	table.insert(List, CallActionModule)
end
if FFlagJoinabilityCTARefactor and not FFlagDisableProfilePlayExperienceActionModule then
	table.insert(List, PlayExperienceActionModule)
end
local function withValidation(Value, Callback)
	-- upvalues: SupportedProfileTypesModule (copy)
	return function(p1)
		-- upvalues: Callback (copy), Value (copy), SupportedProfileTypesModule (upval)
		local CallbackResult = Callback(p1)
		
		if CallbackResult ~= nil then
			assert(type(CallbackResult.onActivated) == "table", Value .. " has onActivated as " .. type(CallbackResult.onActivated) .. ", expected table")
			
			for i in CallbackResult.onActivated do
				local SupportedProfileTypesModuleEntry = SupportedProfileTypesModule[i]
				assert(SupportedProfileTypesModuleEntry and table.find(SupportedProfileTypesModuleEntry, Value), Value .. " has onActivated for " .. tostring(i) .. " but is missing from SupportedProfileTypes")
			end
		end
		return CallbackResult
	end
end

for _, Value in List do
	for i, Value1 in Value do
		assert(T[i] == nil, "Duplicate ProfileAction key: " .. tostring(i))
		
		T[i] = function(p1)
			-- upvalues: Value1 (copy), i (copy), SupportedProfileTypesModule (copy)
			local CallbackResult = Value1(p1)
			
			if CallbackResult ~= nil then
				assert(type(CallbackResult.onActivated) == "table", i .. " has onActivated as " .. type(CallbackResult.onActivated) .. ", expected table")
				
				for i1 in CallbackResult.onActivated do
					local SupportedProfileTypesModuleEntry = SupportedProfileTypesModule[i1]
					assert(SupportedProfileTypesModuleEntry and table.find(SupportedProfileTypesModuleEntry, i), i .. " has onActivated for " .. tostring(i1) .. " but is missing from SupportedProfileTypes")
				end
			end
			return CallbackResult
		end
	end
end
for i1, Value2 in SupportedProfileTypesModule do
	for _, Value3 in Value2 do
		assert(T[Value3] ~= nil, Value3 .. " is listed in SupportedProfileTypes for " .. tostring(i1) .. " but has no matching factory")
	end
end
return T
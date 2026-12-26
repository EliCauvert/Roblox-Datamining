-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local SignalsReactModule = require(Parent.SignalsReact)
local SocialExperimentsModule = require(Parent.SocialExperiments)
local ExpChatOpenChatWindowHasChatAccessExperimentation = SocialExperimentsModule.ExpChatOpenChatWindowHasChatAccessExperimentation
local ExpChatFriendsTabFewFriendsUserExperimentation = SocialExperimentsModule.ExpChatFriendsTabFewFriendsUserExperimentation
local GetFriendsTabVisibilityStoreModule = require(Parent.FriendsChat.GetFriendsTabVisibilityStore)
local GetChatStatusStoreModule = require(ExpChat.Stores.GetChatStatusStore)
local IsUserChatEnabledModule = require(ExpChat.isUserChatEnabled)
local FFlagExpChatOpenChatWindowHasChatAccessExposureModule = require(ExpChat.Flags.FFlagExpChatOpenChatWindowHasChatAccessExposure)
local FFlagExpChatFriendsTabFewFriendsUserExposure = require(Parent.SharedFlags).FFlagExpChatFriendsTabFewFriendsUserExposure
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector

local function selectIsChatWindowVisible(p1)
	return p1.ChatVisibility.isChatWindowEnabled.value
end

return function()
	-- upvalues: UseSelectorFunction (copy), selectIsChatWindowVisible (copy), SignalsReactModule (copy), GetChatStatusStoreModule (copy), IsUserChatEnabledModule (copy), FFlagExpChatFriendsTabFewFriendsUserExposure (copy), GetFriendsTabVisibilityStoreModule (copy), ReactModule (copy), FFlagExpChatOpenChatWindowHasChatAccessExposureModule (copy), ExpChatOpenChatWindowHasChatAccessExperimentation (copy), ExpChatFriendsTabFewFriendsUserExperimentation (copy)
	local UseSelectorResult = UseSelectorFunction(selectIsChatWindowVisible)
	local IsUserChatEnabledModule1 = IsUserChatEnabledModule((SignalsReactModule.useSignalState(GetChatStatusStoreModule(false).getChatStatus)))
	local UseSignalStateResult = if FFlagExpChatFriendsTabFewFriendsUserExposure then SignalsReactModule.useSignalState(GetFriendsTabVisibilityStoreModule(false).getIsEligibleForFewFriendsUserExposure) else false
	ReactModule.useEffect(function()
		-- upvalues: UseSelectorResult (copy), IsUserChatEnabledModule1 (copy), FFlagExpChatOpenChatWindowHasChatAccessExposureModule (upval), ExpChatOpenChatWindowHasChatAccessExperimentation (upval), UseSignalStateResult (copy), ExpChatFriendsTabFewFriendsUserExperimentation (upval)
		if UseSelectorResult and IsUserChatEnabledModule1 then
			if FFlagExpChatOpenChatWindowHasChatAccessExposureModule then
				ExpChatOpenChatWindowHasChatAccessExperimentation.logExposure()
			end
			if UseSignalStateResult then
				ExpChatFriendsTabFewFriendsUserExperimentation.logExposure()
			end
		end
	end, {
		UseSelectorResult,
		IsUserChatEnabledModule1,
		UseSignalStateResult
	})
	
	return nil
end
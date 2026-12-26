-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(script.Parent.getFeedMuteVariant)
local GetMomentsPreferencesStoreModule = require(Moments.Stores.GetMomentsPreferencesStore)
local EventNames = MomentsCommonModule.Analytics.EventNames
local FireAnalyticsEventFunction = MomentsCommonModule.Analytics.fireAnalyticsEvent

return function(Placement, MomentId)
	-- upvalues: GetMomentsPreferencesStoreModule (copy), SignalsReactModule (copy), ReactModule (copy), FireAnalyticsEventFunction (copy), EventNames (copy)
	local MomentsPreferencesStoreModule = GetMomentsPreferencesStoreModule(false)
	local UseSignalStateResult = SignalsReactModule.useSignalState(MomentsPreferencesStoreModule.getFeedGlobalMute)
	
	return {
		isMuted = UseSignalStateResult,
		onActivated = ReactModule.useCallback(function()
			-- upvalues: FireAnalyticsEventFunction (upval), UseSignalStateResult (copy), EventNames (upval), Placement (copy), MomentId (copy), MomentsPreferencesStoreModule (copy)
			FireAnalyticsEventFunction(if UseSignalStateResult then EventNames.FeedUnmuteButtonPressed else EventNames.FeedMuteButtonPressed, { placement = Placement, momentId = MomentId })
			MomentsPreferencesStoreModule.toggleFeedGlobalMute()
		end, {
			UseSignalStateResult,
			Placement,
			MomentId,
			MomentsPreferencesStoreModule
		})
	}
end
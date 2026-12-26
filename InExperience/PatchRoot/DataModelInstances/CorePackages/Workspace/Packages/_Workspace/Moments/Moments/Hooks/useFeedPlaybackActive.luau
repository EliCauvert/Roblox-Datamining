-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local NavigationModule = require(Parent.Navigation)
local SignalsReactModule = require(Parent.SignalsReact)
local UseNavigationFocusFunction = NavigationModule.useNavigationFocus
local UseSignalStateFunction = SignalsReactModule.useSignalState
local UseMomentsTabIsVisibleModule = require(Moments.Hooks.useMomentsTabIsVisible)
local GetMomentsPreferencesStoreModule = require(Moments.Stores.GetMomentsPreferencesStore)
local FeedPlaybackSuspension = MomentsCommonModule.Media.feedPlaybackSuspension

return function(): boolean
	-- upvalues: UseNavigationFocusFunction (copy), UseMomentsTabIsVisibleModule (copy), UseSignalStateFunction (copy), FeedPlaybackSuspension (copy), GetMomentsPreferencesStoreModule (copy)
	local UseNavigationFocusResult = UseNavigationFocusFunction()
	local UseMomentsTabIsVisibleModuleResult = UseMomentsTabIsVisibleModule()
	local UseSignalStateResult = UseSignalStateFunction(FeedPlaybackSuspension.getSuspended)
	local UseSignalStateResult1 = UseSignalStateFunction(GetMomentsPreferencesStoreModule(false).getIsTeleporting)
	
	return UseNavigationFocusResult and (UseMomentsTabIsVisibleModuleResult and (not UseSignalStateResult and not UseSignalStateResult1))
end
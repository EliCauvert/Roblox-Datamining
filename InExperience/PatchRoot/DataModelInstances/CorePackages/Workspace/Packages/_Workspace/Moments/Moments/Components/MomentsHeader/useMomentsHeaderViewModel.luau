-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local Players = game:GetService("Players")
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FFlagMomentsSearchInterfaceModule = require(Moments.Flags.FFlagMomentsSearchInterface)
local AppCompositionModule = require(Parent.AppComposition)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local UseCompositionLayoutFunction = AppCompositionModule.useCompositionLayout
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseDeviceInsetsFunction = MomentsCommonModule.Hooks.useDeviceInsets
local UseStatusBarHeightFunction = MomentsCommonModule.Hooks.useStatusBarHeight
local UseIsTvRemoteDeviceFunction = require(Parent.RoactUtils).Hooks.useIsTvRemoteDevice
local UseSetDrawerVisibleFunction = require(Parent.Drawer).Hooks.useSetDrawerVisible
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local FFlagMomentsCreateAvatarPosts = require(Parent.SharedFlags).FFlagMomentsCreateAvatarPosts
local GetFFlagMomentsAndroidTvEnabledModule = require(Moments.Flags.GetFFlagMomentsAndroidTvEnabled)
local FFlagMomentsFixFeedForDeviceSafeInsetsModule = require(Moments.Flags.FFlagMomentsFixFeedForDeviceSafeInsets)
local FFlagMomentsFollowingFeedModule = require(Moments.Flags.FFlagMomentsFollowingFeed)
local ShouldUseDeviceSafeInsets = require(Parent.Display).shouldUseDeviceSafeInsets
local MomentsFeedTypeModule = require(Moments.Enums.MomentsFeedType)
local _ = require(script.Parent.MomentsHeaderView)
local UseTrendingFeedLabelModule = require(Moments.Hooks.useTrendingFeedLabel)
local Analytics = MomentsCommonModule.Analytics
local EventNames = Analytics.EventNames
local FireAnalyticsEventFunction = Analytics.fireAnalyticsEvent
local Config = {
	title = "Feature.Moments.Tooltip.ShareFirstMomentTitle",
	text = "Feature.Moments.Tooltip.ShareFirstMomentBody"
}
local Config1 = { following = "Feature.Moments.Label.FeedFollowing" }

local function noop() end

local function getAnalyticsFields()
	-- upvalues: Players (copy)
	return {
		identifier = "create_moment",
		userId = tostring(if Players.LocalPlayer then Players.LocalPlayer.UserId else 0),
		timestamp = tostring(os.time())
	}
end

return function(p1, p2, ShowHamburger)
	-- upvalues: UseTokensFunction (copy), UseDeviceInsetsFunction (copy), UseSetDrawerVisibleFunction (copy), UseIsTvRemoteDeviceFunction (copy), UseCompositionLayoutFunction (copy), UseStatusBarHeightFunction (copy), UseLocalizationFunction (copy), Config (copy), FFlagMomentsFollowingFeedModule (copy), Config1 (copy), UseTrendingFeedLabelModule (copy), MomentsFeedTypeModule (copy), noop (copy), ReactModule (copy), FireAnalyticsEventFunction (copy), EventNames (copy), Players (copy), FFlagMomentsFixFeedForDeviceSafeInsetsModule (copy), ShouldUseDeviceSafeInsets (copy), FFlagMomentsCreateAvatarPosts (copy), FFlagMomentsSearchInterfaceModule (copy), GetFFlagMomentsAndroidTvEnabledModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseDeviceInsetsResult = UseDeviceInsetsFunction()
	local UseSetDrawerVisibleResult = UseSetDrawerVisibleFunction()
	local UseIsTvRemoteDeviceResult = UseIsTvRemoteDeviceFunction()
	local UseCompositionLayoutResult = UseCompositionLayoutFunction()
	local UseStatusBarHeightResult = UseStatusBarHeightFunction()
	local Size1400 = UseTokensResult.Size.Size_1400
	local IsShowFtuxTooltip = p1.showFtuxTooltip == true
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local Title = UseLocalizationResult.title
	local Text = UseLocalizationResult.text
	local FeedTypeChips = nil
	local ShowMyMomentsButton = false
	local Size200 = 0
	
	if FFlagMomentsFollowingFeedModule then
		local UseLocalizationResult1 = UseLocalizationFunction(Config1)
		local UseTrendingFeedLabelModuleResult = UseTrendingFeedLabelModule()
		local OnFeedTypeSelectedFunction = p1.onFeedTypeSelected
		
		if OnFeedTypeSelectedFunction ~= nil then
			local SelectedFeedType = p1.selectedFeedType or MomentsFeedTypeModule.Trending
			FeedTypeChips = {
				{
					id = MomentsFeedTypeModule.Trending,
					text = UseTrendingFeedLabelModuleResult,
					isChecked = SelectedFeedType == MomentsFeedTypeModule.Trending,
					onActivated = function()
						-- upvalues: OnFeedTypeSelectedFunction (copy), MomentsFeedTypeModule (upval)
						OnFeedTypeSelectedFunction(MomentsFeedTypeModule.Trending)
					end
				},
				{
					id = MomentsFeedTypeModule.Following,
					text = UseLocalizationResult1.following,
					isChecked = SelectedFeedType == MomentsFeedTypeModule.Following,
					onActivated = function()
						-- upvalues: OnFeedTypeSelectedFunction (copy), MomentsFeedTypeModule (upval)
						OnFeedTypeSelectedFunction(MomentsFeedTypeModule.Following)
					end
				}
			}
			ShowMyMomentsButton = true
			
			if p1.variant == "base" then
				Size200 = UseTokensResult.Size.Size_200
			end
		end
	end
	local OnFtuxTooltipDismissed = p1.onFtuxTooltipDismissed or noop
	local OnCreatePressed = p1.onCreatePressed or noop
	ReactModule.useEffect(function()
		-- upvalues: IsShowFtuxTooltip (copy), FireAnalyticsEventFunction (upval), EventNames (upval), Players (upval)
		if IsShowFtuxTooltip then
			FireAnalyticsEventFunction(EventNames.FTUXTooltipImpression, {
				identifier = "create_moment",
				userId = tostring(if Players.LocalPlayer then Players.LocalPlayer.UserId else 0),
				timestamp = tostring(os.time())
			})
		end
	end, { IsShowFtuxTooltip })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FireAnalyticsEventFunction (upval), EventNames (upval), Players (upval), OnFtuxTooltipDismissed (copy)
		FireAnalyticsEventFunction(EventNames.FTUXTooltipDismissed, {
			identifier = "create_moment",
			userId = tostring(if Players.LocalPlayer then Players.LocalPlayer.UserId else 0),
			timestamp = tostring(os.time())
		})
		OnFtuxTooltipDismissed()
	end, { OnFtuxTooltipDismissed })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: IsShowFtuxTooltip (copy), UseResult (copy), OnCreatePressed (copy)
		if IsShowFtuxTooltip then
			UseResult()
		end
		OnCreatePressed()
	end, { IsShowFtuxTooltip, UseResult, OnCreatePressed })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseSetDrawerVisibleResult (copy)
		UseSetDrawerVisibleResult(true)
	end, { UseSetDrawerVisibleResult })
	local Margin: number = UseCompositionLayoutResult.margin
	local HeaderPadding = {
		left = UDim.new(0, (math.max(UseDeviceInsetsResult.left, Margin))),
		right = UDim.new(0, (math.max(UseDeviceInsetsResult.right, Margin - Size200))),
		top = UDim.new(0, UseStatusBarHeightResult)
	}
	local NewTop = UseDeviceInsetsResult.top + UseTokensResult.Size.Size_2000 + UseTokensResult.Size.Size_1600
	
	if FeedTypeChips ~= nil then
		NewTop += UseTokensResult.Size.Size_800
	end
	return {
		layoutOrder = if p2 then nil else p1.layoutOrder,
		variant = p1.variant,
		showFtuxTooltip = IsShowFtuxTooltip,
		ftuxTooltipTitle = Title,
		ftuxTooltipText = Text,
		onCreateMomentButtonPressed = UseResult1,
		onCreateAvatarMomentPressed = if FFlagMomentsCreateAvatarPosts then p1.onCreateAvatarMomentPressed else nil,
		onFtuxTooltipClosed = UseResult,
		onHamburgerPressed = UseResult2,
		onBack = p1.onBack or noop,
		onClose = p1.onClose or noop,
		onNavigateToTrending = p1.onNavigateToTrending or noop,
		onSearch = if FFlagMomentsSearchInterfaceModule then p1.onSearch else nil,
		onNavigateToMyMoments = p1.onNavigateToMyMoments or noop,
		title = p1.title or "",
		showTopScrim = p1.showTopScrim == true,
		showInteractiveButtons = not (GetFFlagMomentsAndroidTvEnabledModule() and UseIsTvRemoteDeviceResult),
		showHamburger = ShowHamburger,
		showCreateButton = p1.onCreatePressed ~= nil,
		showNavigationMenu = p1.onNavigateToTrending ~= nil and p1.onNavigateToMyMoments ~= nil,
		showMyMomentsButton = ShowMyMomentsButton,
		headerHeight = Size1400,
		headerPadding = HeaderPadding,
		titleTextStyle = UseTokensResult.Color.Content.Emphasis,
		scrimHeight = NewTop,
		scrimTopOffset = if FFlagMomentsFixFeedForDeviceSafeInsetsModule and ShouldUseDeviceSafeInsets then -UseDeviceInsetsResult.top else nil,
		feedTypeChips = FeedTypeChips
	}
end
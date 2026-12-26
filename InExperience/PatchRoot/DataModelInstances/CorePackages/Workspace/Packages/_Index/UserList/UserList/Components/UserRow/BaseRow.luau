-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 17.2ms ]]

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local ReactModule = require(Parent.React)
local UserTile = require(Parent.UserTile).UserTile
local FoundationModule = require(Parent.Foundation)
local _ = require(UserList.Common.Types)
local EnumsModule = require(UserList.Common.Enums)
local ConstantsModule = require(UserList.Common.Constants)
local TextKeysModule = require(UserList.Common.TextKeys)
local GetRowSizeSpecModule = require(script.Parent.getRowSizeSpec)
local UseCtaWithAnalyticsActivatedModule = require(UserList.Hooks.useCtaWithAnalyticsActivated)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local FFlagFriendsPageViewBtnEnabled = require(Parent.SharedFlags).FFlagFriendsPageViewBtnEnabled
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local FFlagUserListCtaIntegrationEnabled = require(Parent.SharedFlags).FFlagUserListCtaIntegrationEnabled
local FFlagUserListSurfaceExtensions = require(Parent.SharedFlags).FFlagUserListSurfaceExtensions
local FFlagUserListClientRowProps = require(Parent.SharedFlags).FFlagUserListClientRowProps
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local FFlagUserListXSmallRow = require(Parent.SharedFlags).FFlagUserListXSmallRow
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled
local View = FoundationModule.View
local Button = FoundationModule.Button
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local IconButton = FoundationModule.IconButton
local IconSize = FoundationModule.Enums.IconSize
local Skeleton = FoundationModule.Skeleton
local Radius = FoundationModule.Enums.Radius
local StatusIndicator = FoundationModule.StatusIndicator
local StatusIndicatorVariant = FoundationModule.Enums.StatusIndicatorVariant
local UseTokensFunction = FoundationModule.Hooks.useTokens
local FillBehavior = FoundationModule.Enums.FillBehavior
local IconName = FoundationModule.Enums.IconName
local Data = {
	Accept = IconName.Check,
	Add = IconName.PersonPlus,
	Chat = IconName.SpeechBubbleAlignCenter,
	Join = IconName.PlaySmall,
	Dismiss = IconName.X,
	Pending = IconName.PersonPlus,
	View = IconName.CircleI,
	Invite = IconName.CircleI,
	Invited = IconName.CircleI
}
local SelectionBehaviorInfo = {
	SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
	SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
	SelectionBehaviorUp = Enum.SelectionBehavior.Escape,
	SelectionBehaviorDown = Enum.SelectionBehavior.Escape
}

local function getInsigniaTileProps(p1)
	-- upvalues: FFlagTrustedFriendStarEnabled (copy)
	return if FFlagTrustedFriendStarEnabled then {
		showInsignia = p1.showInsignia,
		showTrustedLabel = not p1.showInsignia and nil,
		isVerified = if p1.showInsignia then p1.isVerified else nil
	} else {}
end

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), FFlagUserRowCtaAnalytics (copy), UseCtaWithAnalyticsActivatedModule (copy), FFlagUserListSurfaceExtensions (copy), ConstantsModule (copy), FFlagUserListXSmallRow (copy), FFlagUserListClientRowProps (copy), EnumsModule (copy), ReactModule (copy), GetRowSizeSpecModule (copy), Data (copy), UseLocalizationFunction (copy), TextKeysModule (copy), FFlagFriendsPageViewBtnEnabled (copy), FFlagUserListCtaIntegrationEnabled (copy), getInsigniaTileProps (copy), View (copy), UserTile (copy), FoundationModule (copy), FFlagEnableBlackbirdCheck (copy), FFlagProfilePlatformSeededPymk (copy), SelectionBehaviorInfo (copy), StatusIndicator (copy), StatusIndicatorVariant (copy), IconButton (copy), IconSize (copy), ButtonVariant (copy), Button (copy), InputSize (copy), FillBehavior (copy), Skeleton (copy), Radius (copy)
	local UseTokensResult = UseTokensFunction()
	local v1 = nil
	local v2 = nil
	
	if FFlagUserRowCtaAnalytics then
		v1 = UseCtaWithAnalyticsActivatedModule(p1.primaryCta, p1.analytics, p1.analyticsTargetId or p1.userId, p1.analyticsIndex, p1.isSelfProfileCta, p1.onCtaActivated)
		v2 = UseCtaWithAnalyticsActivatedModule(p1.secondaryCta, p1.analytics, p1.analyticsTargetId or p1.userId, p1.analyticsIndex, false, p1.onCtaActivated)
	end
	local IsDisableRowActivation: boolean = FFlagUserListSurfaceExtensions and p1.disableRowActivation == true
	local IsRowSizeMatch = false
	local Enabled = false
	local UserRowHeight = ConstantsModule.USER_ROW_HEIGHT
	
	if not FFlagUserListXSmallRow and FFlagUserListClientRowProps then
		IsRowSizeMatch = p1.layoutMode == EnumsModule.RowLayoutMode.Wide and p1.rowSize == EnumsModule.RowSize.Small
		local IsIsContextualInfoLoading: boolean = p1.isContextualInfoLoading == true or p1.contextualInfo ~= nil and p1.contextualInfo.text ~= nil
		Enabled = IsRowSizeMatch and IsIsContextualInfoLoading
		
		if IsRowSizeMatch then
			UserRowHeight = if IsIsContextualInfoLoading then UseTokensResult.Size.Size_1400 else UseTokensResult.Size.Size_1000
		end
	end
	local UseMemoResult = nil
	local Icon = nil
	
	if FFlagUserListXSmallRow then
		local IsIsContextualInfoLoading: boolean = p1.isContextualInfoLoading == true or p1.contextualInfo ~= nil and p1.contextualInfo.text ~= nil
		UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: GetRowSizeSpecModule (upval), UseTokensResult (copy), p1 (copy), FFlagUserListClientRowProps (upval), IsIsContextualInfoLoading (copy)
			return GetRowSizeSpecModule(UseTokensResult, p1.layoutMode, if FFlagUserListClientRowProps then p1.rowSize else nil, IsIsContextualInfoLoading)
		end, {
			UseTokensResult,
			p1.layoutMode,
			p1.rowSize,
			IsIsContextualInfoLoading
		})
		Icon = if UseMemoResult.iconOnlyPrimaryCta and p1.primaryCta then p1.primaryCta.icon or Data[p1.primaryCta.type] else nil
	end
	local UseLocalizationResult = UseLocalizationFunction({
		Accept = TextKeysModule.Accept,
		Add = TextKeysModule.Add,
		Chat = TextKeysModule.Chat,
		Join = TextKeysModule.Join,
		Pending = TextKeysModule.Pending,
		[EnumsModule.ButtonTypes.Invite] = TextKeysModule.Invite,
		[EnumsModule.ButtonTypes.Invited] = TextKeysModule.Invited,
		[EnumsModule.ButtonTypes.View] = if FFlagFriendsPageViewBtnEnabled or FFlagUserListCtaIntegrationEnabled then TextKeysModule.View else nil
	})
	local InsigniaTileProps = getInsigniaTileProps(p1)
	
	return ReactModule.createElement(View, {
		LayoutOrder = p1.layoutOrder,
		tag = {
			["size-full-0 auto-y align-y-center"] = true,
			["row gap-medium padding-top-medium padding-bottom-medium padding-right-xsmall flex-x-between"] = if FFlagUserListXSmallRow then UseMemoResult.rowPadding == "Standard" elseif FFlagUserListClientRowProps then p1.layoutMode == EnumsModule.RowLayoutMode.Wide and not Enabled else p1.layoutMode == EnumsModule.RowLayoutMode.Wide,
			["row flex-x-between gap-medium padding-bottom-xsmall padding-right-xsmall padding-top-medium"] = if FFlagUserListXSmallRow then UseMemoResult.rowPadding == "TrimmedBottom" elseif FFlagUserListClientRowProps then Enabled else nil,
			["col gap-small padding-medium bg-surface-100 radius-medium"] = p1.layoutMode == EnumsModule.RowLayoutMode.Compact
		}
	}, {
		UserTileContainer = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = {
				fill = p1.layoutMode == EnumsModule.RowLayoutMode.Wide,
				["size-full-0 auto-y"] = p1.layoutMode == EnumsModule.RowLayoutMode.Compact
			},
			Size = if FFlagUserListXSmallRow then if UseMemoResult.tileHeight then UDim2.fromOffset(0, UseMemoResult.tileHeight) else nil elseif FFlagUserListClientRowProps then if p1.layoutMode == EnumsModule.RowLayoutMode.Wide then UDim2.new(0, 0, 0, UserRowHeight) else nil elseif p1.layoutMode == EnumsModule.RowLayoutMode.Wide then UDim2.new(0, 0, 0, ConstantsModule.USER_ROW_HEIGHT) else nil
		}, {
			UserTile = ReactModule.createElement(UserTile, {
				userId = p1.userId or "",
				avatarThumbnailUrl = p1.avatarThumbnailUrl,
				userPresenceType = p1.userPresenceType or FoundationModule.Enums.UserPresence.None,
				title = p1.title,
				subtitle = p1.subtitle,
				layoutMode = p1.layoutMode,
				onActivated = if IsDisableRowActivation then nil else p1.onActivated,
				selectable = not IsDisableRowActivation and (p1.selectable == nil or p1.selectable),
				isTitleLoading = p1.isTitleLoading,
				isSubtitleLoading = p1.isSubtitleLoading,
				contextualInfo = p1.contextualInfo and p1.contextualInfo.text,
				isContextualInfoLoading = p1.isContextualInfoLoading,
				avatarSize = if FFlagUserListXSmallRow then UseMemoResult.avatarSize elseif FFlagUserListClientRowProps then if p1.layoutMode == EnumsModule.RowLayoutMode.Compact then UDim2.new(0, UseTokensResult.Size.Size_1400, 0, UseTokensResult.Size.Size_1400) elseif IsRowSizeMatch then UDim2.new(0, UseTokensResult.Size.Size_1000, 0, UseTokensResult.Size.Size_1000) else nil elseif p1.layoutMode == EnumsModule.RowLayoutMode.Compact then UDim2.new(0, UseTokensResult.Size.Size_1400, 0, UseTokensResult.Size.Size_1400) else nil,
				subtitleStyle = if FFlagUserListXSmallRow then if UseMemoResult.useSmallSubtitle then UseTokensResult.Typography.BodySmall else nil elseif FFlagUserListClientRowProps and IsRowSizeMatch then UseTokensResult.Typography.BodySmall else nil,
				trustedConnectionIndicatorEnabled = p1.trustedConnectionIndicatorEnabled,
				isRobloxSubscriber = if FFlagEnableBlackbirdCheck then p1.isRobloxSubscriber else nil,
				showInsignia = InsigniaTileProps.showInsignia,
				showTrustedLabel = InsigniaTileProps.showTrustedLabel,
				isVerified = InsigniaTileProps.isVerified,
				customTextTruncation = if FFlagProfilePlatformSeededPymk then p1.textTruncation else nil,
				hideAvatar = if FFlagUserListXSmallRow then UseMemoResult.hideAvatar else nil
			})
		}),
		TrailingSection = ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = {
				["gap-xsmall"] = true,
				["row align-y-center auto-xy"] = p1.layoutMode == EnumsModule.RowLayoutMode.Wide,
				["col size-full-0 auto-y align-x-center"] = p1.layoutMode == EnumsModule.RowLayoutMode.Compact
			},
			selectionGroup = if IsDisableRowActivation and p1.layoutMode == EnumsModule.RowLayoutMode.Wide then SelectionBehaviorInfo else nil
		}, {
			StatusIndicatorContainer = if p1.shouldShowNewIndicator then ReactModule.createElement(View, { LayoutOrder = 1, tag = "auto-xy padding-right-small" }, {
				StatusIndicator = ReactModule.createElement(StatusIndicator, { variant = StatusIndicatorVariant.Emphasis })
			}) else nil,
			PrimaryActionCta = if p1.primaryCta and p1.primaryCta.onActivated then if FFlagUserListXSmallRow and Icon then ReactModule.createElement(IconButton, {
				LayoutOrder = 2,
				icon = Icon,
				size = IconSize.Small,
				variant = (FFlagFriendsPageViewBtnEnabled or FFlagUserListCtaIntegrationEnabled) and p1.primaryCta.variant or ButtonVariant.SoftEmphasis,
				onActivated = if FFlagUserRowCtaAnalytics then v1 else p1.primaryCta.onActivated,
				isDisabled = p1.primaryCta.isDisabled,
				isLoading = p1.primaryCta.isLoading
			}) elseif p1.layoutMode == EnumsModule.RowLayoutMode.Wide then ReactModule.createElement(View, {
				LayoutOrder = 2,
				tag = "auto-xy",
				sizeConstraint = {
					MinSize = if p1.primaryCta.minWidth then Vector2.new(p1.primaryCta.minWidth, 0) else nil,
					MaxSize = if p1.primaryCta.maxWidth then Vector2.new(p1.primaryCta.maxWidth, math.huge) else nil
				}
			}, {
				Button = ReactModule.createElement(Button, {
					text = UseLocalizationResult[p1.primaryCta.type],
					size = InputSize.Small,
					variant = (FFlagFriendsPageViewBtnEnabled or FFlagUserListCtaIntegrationEnabled) and p1.primaryCta.variant or ButtonVariant.SoftEmphasis,
					onActivated = if FFlagUserRowCtaAnalytics then v1 else p1.primaryCta.onActivated,
					isDisabled = p1.primaryCta.isDisabled,
					isLoading = p1.primaryCta.isLoading,
					fillBehavior = FillBehavior.Fill
				})
			}) else ReactModule.createElement(Button, {
				LayoutOrder = 2,
				text = UseLocalizationResult[p1.primaryCta.type],
				size = InputSize.Small,
				variant = (FFlagFriendsPageViewBtnEnabled or FFlagUserListCtaIntegrationEnabled) and p1.primaryCta.variant or ButtonVariant.SoftEmphasis,
				onActivated = if FFlagUserRowCtaAnalytics then v1 else p1.primaryCta.onActivated,
				isDisabled = p1.primaryCta.isDisabled,
				isLoading = p1.primaryCta.isLoading,
				width = if p1.layoutMode == EnumsModule.RowLayoutMode.Compact then UDim.new(1, 0) else nil
			}) elseif FFlagUserListCtaIntegrationEnabled and p1.ctaLoading and p1.layoutMode == EnumsModule.RowLayoutMode.Wide then ReactModule.createElement(Skeleton, {
				LayoutOrder = 2,
				Size = UDim2.fromOffset(if FFlagUserListXSmallRow and UseMemoResult.iconOnlyPrimaryCta then UseTokensResult.Size.Size_800 else p1.ctaLoading.minWidth or 0, UseTokensResult.Size.Size_800),
				radius = Radius.Medium
			}) else nil,
			SecondaryActionCta = if p1.layoutMode == EnumsModule.RowLayoutMode.Wide and (p1.secondaryCta and p1.secondaryCta.icon and p1.secondaryCta.onActivated) then ReactModule.createElement(IconButton, {
				LayoutOrder = 3,
				icon = p1.secondaryCta.icon,
				size = IconSize.Small,
				variant = ButtonVariant.Utility,
				onActivated = if FFlagUserRowCtaAnalytics then v2 else p1.secondaryCta.onActivated,
				isDisabled = p1.secondaryCta.isDisabled,
				isLoading = p1.secondaryCta.isLoading
			}) else nil,
			TrailingContentWrapper = if p1.layoutMode == EnumsModule.RowLayoutMode.Wide and p1.trailingContent then ReactModule.createElement(View, { tag = "auto-xy", LayoutOrder = 4 }, { Content = p1.trailingContent }) else nil
		})
	})
end)
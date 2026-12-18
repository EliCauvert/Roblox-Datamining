local UserTile = script:FindFirstAncestor("UserTile")
local Parent = UserTile.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseTextSizeOffsetFunction = FoundationModule.Hooks.useTextSizeOffset
local Llama = require(Parent.LuaSocialLibrariesDeps).llama
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local VerifiedBadgeModule = require(Parent.VerifiedBadges.VerifiedBadge)
local ConstantsModule = require(UserTile.Constants)
local LayoutModeModule = require(script.Parent.Parent.Enums.LayoutMode)
local TextKeysModule = require(UserTile.TextKeys)
local View = FoundationModule.View
local Text = FoundationModule.Text
local Image = FoundationModule.Image
local Icon = FoundationModule.Icon
local Skeleton = FoundationModule.Skeleton
local Enums = FoundationModule.Enums
local StateLayerAffordance = Enums.StateLayerAffordance
local Radius = Enums.Radius
local IconSize = Enums.IconSize
local IdentityIndicatorSize = Enums.IdentityIndicatorSize
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader
local FFlagUserTileFixTruncatedTitleHeightModule = require(UserTile.Flags.FFlagUserTileFixTruncatedTitleHeight)
local FFlagHidePremiumIconography = require(Parent.SharedFlags).FFlagHidePremiumIconography
local FFlagUserTileTitleStackAddExtraInfo = require(Parent.SharedFlags).FFlagUserTileTitleStackAddExtraInfo
local FFlagSocialCarouselInGameTitleMarquee = require(Parent.SharedFlags).FFlagSocialCarouselInGameTitleMarquee
local FFlagProfilePlatformUniformIdentityBadgeSize = require(Parent.SharedFlags).FFlagProfilePlatformUniformIdentityBadgeSize
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled
local config = { layoutOrder = 2 }

return function(p1)
	-- upvalues: Llama (copy), config (copy), UseTokensFunction (copy), LayoutModeModule (copy), ReactModule (copy), Image (copy), FFlagSocialCarouselInGameTitleMarquee (copy), FFlagUserTileTitleStackAddExtraInfo (copy), ConstantsModule (copy), FFlagUserTileFixTruncatedTitleHeightModule (copy), UseTextSizeOffsetFunction (copy), FFlagHidePremiumIconography (copy), UseLocalizationFunction (copy), TextKeysModule (copy), FFlagTrustedFriendStarEnabled (copy), IconSize (copy), IdentityIndicatorSize (copy), View (copy), Skeleton (copy), Radius (copy), FFlagProfilePlatformNewProfileHeader (copy), Text (copy), VerifiedBadgeModule (copy), FFlagProfilePlatformUniformIdentityBadgeSize (copy), FoundationModule (copy), StateLayerAffordance (copy), Icon (copy)
	local JoinResult = Llama.Dictionary.join(config, p1 or {})
	local UseTokensResult = UseTokensFunction()
	local AlignXCenter: string = if JoinResult.layoutMode == LayoutModeModule.compact then "align-x-center" else "align-x-left"
	local Element = if JoinResult.titleIcon then ReactModule.createElement(Image, {
		tag = "size-300-300 radius-circle",
		LayoutOrder = 1,
		Image = JoinResult.titleIcon
	}) else nil
	local Subtitle = if typeof(JoinResult.subtitle) == "string" then JoinResult.subtitle else nil
	local Subtitle1 = if FFlagSocialCarouselInGameTitleMarquee and typeof(JoinResult.subtitle) == "table" then JoinResult.subtitle else nil
	local IsLayoutModeMatch: boolean = (not JoinResult.contextualInfo or Subtitle) and (JoinResult.layoutMode == LayoutModeModule.compact or Subtitle ~= nil)
	local FontSizeDelta = (JoinResult.titleStyle or UseTokensResult.Typography.TitleMedium).FontSize - UseTokensResult.Padding.XSmall * 2
	local FontSizeDelta1 = (JoinResult.subtitleStyle or UseTokensResult.Typography.BodyMedium).FontSize - UseTokensResult.Padding.XSmall * 2
	local FontSizeDelta2 = (JoinResult.contextualInfoStyle or UseTokensResult.Typography.BodySmall).FontSize - UseTokensResult.Padding.XSmall * 2
	local FontSizeDelta3 = if FFlagUserTileTitleStackAddExtraInfo then (JoinResult.extraInfoStyle or UseTokensResult.Typography.BodySmall).FontSize - UseTokensResult.Padding.XSmall * 2 else 0
	local CONTEXTUALINFOSHIMMERWIDTHSCALECOMPACT = nil
	local TITLESHIMMERWIDTHSCALECOMPACT = nil
	local SUBTITLESHIMMERWIDTHSCALECOMPACT = nil
	local EXTRAINFOSHIMMERWIDTHSCALECOMPACT = nil
	
	if JoinResult.layoutMode == LayoutModeModule.compact then
		TITLESHIMMERWIDTHSCALECOMPACT = ConstantsModule.TITLE_SHIMMER_WIDTH_SCALE_COMPACT
		SUBTITLESHIMMERWIDTHSCALECOMPACT = ConstantsModule.SUBTITLE_SHIMMER_WIDTH_SCALE_COMPACT
		CONTEXTUALINFOSHIMMERWIDTHSCALECOMPACT = ConstantsModule.CONTEXTUAL_INFO_SHIMMER_WIDTH_SCALE_COMPACT
		EXTRAINFOSHIMMERWIDTHSCALECOMPACT = ConstantsModule.EXTRA_INFO_SHIMMER_WIDTH_SCALE_COMPACT
	else
		TITLESHIMMERWIDTHSCALECOMPACT = ConstantsModule.TITLE_SHIMMER_WIDTH_SCALE_WIDE
		SUBTITLESHIMMERWIDTHSCALECOMPACT = ConstantsModule.SUBTITLE_SHIMMER_WIDTH_SCALE_WIDE
		CONTEXTUALINFOSHIMMERWIDTHSCALECOMPACT = ConstantsModule.CONTEXTUAL_INFO_SHIMMER_WIDTH_SCALE_WIDE
		EXTRAINFOSHIMMERWIDTHSCALECOMPACT = ConstantsModule.EXTRA_INFO_SHIMMER_WIDTH_SCALE_WIDE
	end
	local AlignXCenter1: string = if JoinResult.layoutMode == LayoutModeModule.compact then "align-x-center" else "align-x-left"
	local SizeFull: string = if JoinResult.layoutMode == LayoutModeModule.compact then "size-full-0" else "grow"
	local CustomTextTruncation = JoinResult.customTextTruncation or Enum.TextTruncate.AtEnd
	local TitleStyle = JoinResult.titleStyle or UseTokensResult.Typography.TitleMedium
	local UseTextSizeOffsetResult = if FFlagUserTileFixTruncatedTitleHeightModule then UseTextSizeOffsetFunction() else 0
	local Ceiled = if FFlagUserTileFixTruncatedTitleHeightModule and CustomTextTruncation ~= Enum.TextTruncate.None and type(TitleStyle) == "table" and TitleStyle.FontSize and TitleStyle.LineHeight then math.ceil((TitleStyle.FontSize + UseTextSizeOffsetResult) * TitleStyle.LineHeight) else nil
	local IsIsRobloxSubscriber = JoinResult.isRobloxSubscriber == true
	local NoIsIsRobloxSubscriber: boolean = not FFlagHidePremiumIconography and (JoinResult.isPremium and not IsIsRobloxSubscriber)
	local UseLocalizationResult = UseLocalizationFunction({
		trustedLabel = TextKeysModule.trustedLabel,
		unfilteredChatLabel = TextKeysModule.unfilteredChatLabel
	})
	local IsShouldShowUnfilteredChatIndicator = JoinResult.shouldShowUnfilteredChatIndicator == true
	local IsTrusted = (JoinResult.trustedConnectionIndicatorEnabled and JoinResult.isTrustedConnection) == true
	local IsShowInsignia: boolean = FFlagTrustedFriendStarEnabled and JoinResult.showInsignia == true
	local NoFFlagTrustedFriendStarEnabled: boolean = not FFlagTrustedFriendStarEnabled or JoinResult.showTrustedLabel ~= false
	local NoFFlagTrustedFriendStarEnabled1: boolean = IsTrusted and NoFFlagTrustedFriendStarEnabled
	local Small = if IsShowInsignia then if JoinResult.badgeSize == IconSize.XSmall then IdentityIndicatorSize.Small elseif JoinResult.badgeSize == nil or JoinResult.badgeSize == IconSize.Small then IdentityIndicatorSize.Medium else IdentityIndicatorSize.Large else nil
	local IsNotSubtitleMatch: boolean = Subtitle ~= nil and Subtitle ~= ""
	local OnTitleStackActivated = if FFlagTrustedFriendStarEnabled then JoinResult.onTitleStackActivated else nil
	local OnSubtitleClicked = if FFlagTrustedFriendStarEnabled and OnTitleStackActivated then nil else JoinResult.onSubtitleClicked
	local config1 = {
		Title = if JoinResult.isTitleLoading then ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = `size-full-0 auto-y padding-xsmall {AlignXCenter1}`
		}, {
			TitleSkeleton = ReactModule.createElement(Skeleton, {
				Size = UDim2.new(TITLESHIMMERWIDTHSCALECOMPACT, 0, 0, FontSizeDelta),
				radius = Radius.Small
			})
		}) else ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = `size-full-0 row auto-y gap-xxsmall align-y-center {AlignXCenter}`
		}, {
			TitleIcon = Element,
			TitleText = if FFlagProfilePlatformNewProfileHeader then JoinResult.title and ReactModule.createElement(View, {
				LayoutOrder = 2,
				tag = {
					["row align-y-center content-emphasis"] = true,
					["gap-xsmall"] = not IsShowInsignia,
					["auto-xy text-align-x-center"] = JoinResult.layoutMode == LayoutModeModule.compact,
					["auto-y size-full-0 text-align-x-left"] = JoinResult.layoutMode == LayoutModeModule.wide
				}
			}, {
				Title = ReactModule.createElement(Text, {
					LayoutOrder = 1,
					RichText = true,
					testId = "--title-stack-title",
					tag = if FFlagUserTileFixTruncatedTitleHeightModule then {
						["shrink content-default"] = true,
						["auto-xy"] = Ceiled == nil,
						["auto-x"] = Ceiled ~= nil,
						["text-align-x-left"] = JoinResult.layoutMode == LayoutModeModule.wide,
						["text-align-x-center"] = JoinResult.layoutMode == LayoutModeModule.compact
					} else {
						["shrink content-default auto-xy"] = true,
						["text-align-x-left"] = JoinResult.layoutMode == LayoutModeModule.wide,
						["text-align-x-center"] = JoinResult.layoutMode == LayoutModeModule.compact
					},
					Size = if FFlagUserTileFixTruncatedTitleHeightModule and Ceiled then UDim2.fromOffset(0, Ceiled) else nil,
					fontStyle = TitleStyle,
					Text = JoinResult.title,
					TextTruncate = CustomTextTruncation
				}),
				BadgesRow = if IsShowInsignia then nil else ReactModule.createElement(View, {
					tag = "row align-y-center auto-xy content-default gap-xxsmall",
					["text-align-x-left"] = JoinResult.layoutMode == LayoutModeModule.wide,
					["text-align-x-center"] = JoinResult.layoutMode == LayoutModeModule.compact,
					LayoutOrder = 2
				}, {
					VerifiedBadge = JoinResult.isVerified and ReactModule.createElement(VerifiedBadgeModule, {
						LayoutOrder = 2,
						size = FFlagProfilePlatformUniformIdentityBadgeSize and JoinResult.badgeSize or IconSize.Large
					}),
					SubscriptionBadge = if IsIsRobloxSubscriber then ReactModule.createElement(FoundationModule.Icon, {
						LayoutOrder = 3,
						name = FoundationModule.Enums.IconName.RobloxPlus,
						size = FFlagProfilePlatformUniformIdentityBadgeSize and JoinResult.badgeSize or FoundationModule.Enums.IconSize.Small,
						style = UseTokensResult.Color.Content.Emphasis
					}) else nil,
					PremiumBadge = if NoIsIsRobloxSubscriber then ReactModule.createElement(FoundationModule.Icon, {
						LayoutOrder = 4,
						name = FoundationModule.Enums.IconName.Premium,
						size = FFlagProfilePlatformUniformIdentityBadgeSize and JoinResult.badgeSize or FoundationModule.Enums.IconSize.Large
					}) else nil,
					AdminBadge = JoinResult.isRobloxAdmin and ReactModule.createElement(FoundationModule.Icon, {
						LayoutOrder = 5,
						name = FoundationModule.Enums.IconName.Tilt,
						size = FFlagProfilePlatformUniformIdentityBadgeSize and JoinResult.badgeSize or FoundationModule.Enums.IconSize.Large
					})
				}),
				InsigniaGroup = if IsShowInsignia then ReactModule.createElement(FoundationModule.IdentityIndicator, {
					LayoutOrder = 2,
					size = Small,
					isTrusted = IsTrusted,
					isVerified = JoinResult.isVerified,
					isPlus = IsIsRobloxSubscriber,
					isBuilder = JoinResult.isRobloxAdmin
				}) else nil
			}) else JoinResult.title and ReactModule.createElement(Text, {
				LayoutOrder = 2,
				RichText = true,
				testId = "--title-stack-title",
				tag = if FFlagUserTileFixTruncatedTitleHeightModule then {
					["content-emphasis"] = true,
					["auto-xy text-align-x-center"] = JoinResult.layoutMode == LayoutModeModule.compact and Ceiled == nil,
					["auto-x text-align-x-center"] = JoinResult.layoutMode == LayoutModeModule.compact and Ceiled ~= nil,
					["size-full-0 auto-y text-align-x-left"] = JoinResult.layoutMode == LayoutModeModule.wide and Ceiled == nil,
					["text-align-x-left"] = JoinResult.layoutMode == LayoutModeModule.wide and Ceiled ~= nil
				} else {
					["content-emphasis"] = true,
					["auto-xy text-align-x-center"] = JoinResult.layoutMode == LayoutModeModule.compact,
					["auto-y size-full-0 text-align-x-left"] = JoinResult.layoutMode == LayoutModeModule.wide
				},
				Size = if FFlagUserTileFixTruncatedTitleHeightModule and Ceiled then UDim2.new(if JoinResult.layoutMode == LayoutModeModule.wide then 1 else 0, 0, 0, Ceiled) else nil,
				fontStyle = TitleStyle,
				Text = JoinResult.title,
				TextTruncate = CustomTextTruncation
			}) or nil
		}),
		Subtitle = if Subtitle1 then Subtitle1 elseif JoinResult.isSubtitleLoading then ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = `size-full-0 auto-y padding-xsmall {AlignXCenter1}`
		}, {
			SubtitleSkeleton = ReactModule.createElement(Skeleton, {
				Size = UDim2.new(SUBTITLESHIMMERWIDTHSCALECOMPACT, 0, 0, FontSizeDelta1),
				radius = Radius.Small
			})
		}) elseif IsLayoutModeMatch or IsShouldShowUnfilteredChatIndicator then ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = {
				["row auto-y size-full-0 align-y-center"] = true,
				["align-x-center"] = JoinResult.layoutMode == LayoutModeModule.compact,
				["align-x-left"] = JoinResult.layoutMode == LayoutModeModule.wide
			},
			onActivated = if OnSubtitleClicked then function()
				-- upvalues: OnSubtitleClicked (copy)
				OnSubtitleClicked()
			end else nil,
			stateLayer = if OnSubtitleClicked then { affordance = StateLayerAffordance.None } else nil
		}, {
			SubtitleText = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				RichText = true,
				testId = "--title-stack-subtitle",
				tag = {
					["auto-xy shrink content-default"] = true,
					["text-align-x-center"] = JoinResult.layoutMode == LayoutModeModule.compact,
					["text-align-x-left"] = JoinResult.layoutMode == LayoutModeModule.wide
				},
				fontStyle = JoinResult.subtitleStyle or UseTokensResult.Typography.BodyMedium,
				Text = Subtitle or "",
				TextTruncate = CustomTextTruncation
			}),
			TCTextLabel = if NoFFlagTrustedFriendStarEnabled1 then ReactModule.createElement(Text, {
				LayoutOrder = 2,
				RichText = true,
				tag = {
					["auto-xy content-default"] = true,
					["text-align-x-center"] = JoinResult.layoutMode == LayoutModeModule.compact,
					["text-align-x-left"] = JoinResult.layoutMode == LayoutModeModule.wide
				},
				fontStyle = JoinResult.subtitleStyle or UseTokensResult.Typography.BodyMedium,
				Text = (if IsNotSubtitleMatch then " • " else "") .. UseLocalizationResult.trustedLabel,
				TextTruncate = CustomTextTruncation
			}) else nil,
			UnfilteredChatLabel = if IsShouldShowUnfilteredChatIndicator then ReactModule.createElement(Text, {
				LayoutOrder = 3,
				RichText = true,
				tag = {
					["auto-xy content-default"] = true,
					["text-align-x-center"] = JoinResult.layoutMode == LayoutModeModule.compact,
					["text-align-x-left"] = JoinResult.layoutMode == LayoutModeModule.wide
				},
				fontStyle = JoinResult.subtitleStyle or UseTokensResult.Typography.BodyMedium,
				Text = (if IsNotSubtitleMatch or NoFFlagTrustedFriendStarEnabled1 then " • " else "") .. UseLocalizationResult.unfilteredChatLabel,
				TextTruncate = CustomTextTruncation
			}) else nil
		}) else nil,
		ContextualInfo = if JoinResult.isContextualInfoLoading then ReactModule.createElement(View, {
			LayoutOrder = 3,
			tag = `size-full-0 auto-y padding-xsmall {AlignXCenter1}`
		}, {
			ContextualInfoSkeleton = ReactModule.createElement(Skeleton, {
				Size = UDim2.new(CONTEXTUALINFOSHIMMERWIDTHSCALECOMPACT, 0, 0, FontSizeDelta2),
				radius = Radius.Small
			})
		}) else JoinResult.contextualInfo and (if JoinResult.contextualInfoIcon then ReactModule.createElement(View, {
			LayoutOrder = 3,
			tag = {
				["row align-y-center gap-xsmall size-full-0 auto-y"] = true,
				["align-x-center"] = JoinResult.layoutMode == LayoutModeModule.compact,
				["align-x-left"] = JoinResult.layoutMode == LayoutModeModule.wide
			}
		}, {
			ContextualInfoIcon = ReactModule.createElement(Icon, {
				LayoutOrder = 1,
				name = JoinResult.contextualInfoIcon,
				size = IconSize.XSmall
			}),
			ContextualInfoText = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				RichText = true,
				tag = { ["shrink auto-xy"] = true },
				fontStyle = JoinResult.contextualInfoStyle or UseTokensResult.Typography.BodySmall,
				TextTruncate = CustomTextTruncation,
				Text = JoinResult.contextualInfo
			})
		}) else ReactModule.createElement(Text, {
			LayoutOrder = 3,
			RichText = true,
			tag = {
				["size-full-0 auto-y"] = true,
				["text-align-x-center"] = JoinResult.layoutMode == LayoutModeModule.compact,
				["text-align-x-left"] = JoinResult.layoutMode == LayoutModeModule.wide
			},
			fontStyle = JoinResult.contextualInfoStyle or UseTokensResult.Typography.BodySmall,
			TextTruncate = CustomTextTruncation,
			Text = JoinResult.contextualInfo
		})) or nil,
		ExtraInfo = if FFlagUserTileTitleStackAddExtraInfo and JoinResult.isExtraInfoLoading then ReactModule.createElement(View, {
			LayoutOrder = 4,
			tag = `size-full-0 auto-y padding-xsmall {AlignXCenter1}`
		}, {
			ExtraInfoSkeleton = ReactModule.createElement(Skeleton, {
				Size = UDim2.new(EXTRAINFOSHIMMERWIDTHSCALECOMPACT, 0, 0, FontSizeDelta3),
				radius = Radius.Small
			})
		}) elseif FFlagUserTileTitleStackAddExtraInfo and JoinResult.extraInfo then ReactModule.createElement(Text, {
			LayoutOrder = 4,
			RichText = true,
			tag = {
				["size-full-0 auto-y"] = true,
				["text-align-x-center"] = JoinResult.layoutMode == LayoutModeModule.compact,
				["text-align-x-left"] = JoinResult.layoutMode == LayoutModeModule.wide
			},
			fontStyle = JoinResult.extraInfoStyle or UseTokensResult.Typography.BodySmall,
			TextTruncate = CustomTextTruncation,
			Text = JoinResult.extraInfo,
			onActivated = JoinResult.onExtraInfoClicked,
			stateLayer = if JoinResult.onExtraInfoClicked then { affordance = StateLayerAffordance.None } else nil
		}) else nil
	}
	
	if FFlagTrustedFriendStarEnabled and OnTitleStackActivated then
		config1.TitleStackButton = ReactModule.createElement(View, {
			tag = "size-full-0 auto-y col",
			LayoutOrder = 1,
			testId = "--title-stack-button",
			onActivated = OnTitleStackActivated,
			selection = { Selectable = true },
			stateLayer = { affordance = StateLayerAffordance.None }
		}, { Title = config1.Title, Subtitle = config1.Subtitle })
		config1.Title = nil
		config1.Subtitle = nil
	end
	return ReactModule.createElement(View, {
		tag = `{SizeFull} auto-y col`,
		LayoutOrder = JoinResult.layoutOrder
	}, config1)
end
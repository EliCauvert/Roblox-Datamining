local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local TweenService = game:GetService("TweenService")
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local AdMenuModule = require(InterstitialAdPlayer.Components.AdMenu)
local OverMediaControlsModule = require(InterstitialAdPlayer.Components.OverMediaControls)
local _ = require(InterstitialAdPlayer.types)
local FFlagLuaAppInterstitialAdCreativeFieldsModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdCreativeFields)
local FFlagLuaAppInterstitialAdEndCardDesignReviewModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCardDesignReview)
local FFlagLuaAppInterstitialAdEndCardImageModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCardImage)
local FFlagLuaAppInterstitialAdPlayerR1Module = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR1)
local FFlagLuaAppInterstitialAdPlayerR5Module = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local FFlagLuaAppInterstitialAdPlusUpsellModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsell)
local Badge = FoundationModule.Badge
local Button = FoundationModule.Button
local Icon = FoundationModule.Icon
local Image = FoundationModule.Image
local Text = FoundationModule.Text
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local UseTokensFunction = FoundationModule.Hooks.useTokens
local View = FoundationModule.View
local BadgeShape = FoundationModule.Enums.BadgeShape
local BadgeVariant = FoundationModule.Enums.BadgeVariant
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconPosition = FoundationModule.Enums.IconPosition
local IconSize = FoundationModule.Enums.IconSize
local IconVariant = FoundationModule.Enums.IconVariant
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide
local InputSize = FoundationModule.Enums.InputSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Transparency: number = if FFlagLuaAppInterstitialAdEndCardDesignReviewModule then 0.1 else 0.25

local function fadeIn(Time, ReducedMotion, p1)
	-- upvalues: TweenService (copy)
	local MapResult = Time:map(function(p2)
		-- upvalues: ReducedMotion (copy), p1 (copy), TweenService (upval)
		return if ReducedMotion then 1 else TweenService:GetValue(math.clamp((p2 - p1) / 0.4, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
	end)
	
	return {
		GroupTransparency = MapResult:map(function(p2: number): number
			return 1 - p2
		end),
		Visible = MapResult:map(function(p2: number): boolean
			return p2 > 0
		end)
	}
end

local function BackgroundImage(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), Image (copy), View (copy)
	local UseTokensResult = UseTokensFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), p1 (copy)
		if not UseRefResult.current and p1.onEvent then
			UseRefResult.current = true
			p1.onEvent("shown")
		end
	end, { p1.onEvent })
	local UseRefResult1 = ReactModule.useRef(false)
	
	return if UseStateResult then nil else ReactModule.createElement(Image, {
		testId = "interstitial-ad-player--end-card-image",
		tag = "size-full",
		ZIndex = 0,
		Image = p1.image,
		ScaleType = Enum.ScaleType.Fit,
		onLoaded = function(AssetFetchStatus)
			-- upvalues: UseRefResult1 (copy), p1 (copy), UseStateResult2 (copy)
			local IsAssetFetchStatusMatch = AssetFetchStatus == Enum.AssetFetchStatus.Success
			
			if not UseRefResult1.current and p1.onEvent then
				UseRefResult1.current = true
				p1.onEvent(if IsAssetFetchStatusMatch then "loaded" else "failed")
			end
			if not IsAssetFetchStatusMatch then
				UseStateResult2(true)
			end
		end
	}, {
		Tint = ReactModule.createElement(View, {
			tag = "size-full",
			backgroundStyle = {
				Transparency = 0.25,
				Color3 = UseTokensResult.Color.Common.Backdrop.Color3
			}
		})
	})
end

return function(p1)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), FFlagLuaAppInterstitialAdPlayerR1Module (copy), OverMediaControlsModule (copy), FFlagLuaAppInterstitialAdPlusUpsellModule (copy), UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), UsePreferencesFunction (copy), fadeIn (copy), ReactModule (copy), FFlagLuaAppInterstitialAdCreativeFieldsModule (copy), View (copy), Text (copy), Transparency (copy), FFlagLuaAppInterstitialAdEndCardImageModule (copy), BackgroundImage (copy), Image (copy), Button (copy), ButtonVariant (copy), InputSize (copy), AdMenuModule (copy), PopoverSide (copy), PopoverAlign (copy), FFlagLuaAppInterstitialAdEndCardDesignReviewModule (copy), Badge (copy), IconPosition (copy), IconVariant (copy), BadgeVariant (copy), BadgeShape (copy), FFlagLuaAppInterstitialAdPlayerR5Module (copy), Icon (copy), IconSize (copy)
	local UseTokensResult = UseTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction({
		Ad = "Feature.NativeAds.Label.Ad",
		Play = if FFlagLuaAppInterstitialAdPlayerR1Module then nil else "Feature.ExperienceDetails.PlayButtonText.Play",
		Cta = OverMediaControlsModule.ctaLabelKey(p1.ctaButtonType),
		SkipAd = if FFlagLuaAppInterstitialAdPlayerR1Module then "CoreScripts.Ads.Label.SkipAd" else nil,
		GoAdFree = if FFlagLuaAppInterstitialAdPlayerR1Module and FFlagLuaAppInterstitialAdPlusUpsellModule then "CoreScripts.Ads.Action.GoAdFree" else nil,
		AutoJoin = if FFlagLuaAppInterstitialAdPlayerR1Module or not p1.secondsLeft then nil else {
			"CoreScripts.Ads.Label.InterstitialEndCardAutoJoin",
			RBX_NUMBER = p1.secondsLeft
		}
	})
	local UseFocusRootResult = UseFocusRootFunction({
		isAutoFocusRoot = true,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isFocusable = if FFlagLuaAppInterstitialAdPlayerR1Module then p1.isCovered ~= true else nil
	})
	local ReducedMotion = UsePreferencesFunction().reducedMotion
	local FadeInResult = fadeIn(p1.time, ReducedMotion, 0)
	local FadeInResult1 = if FFlagLuaAppInterstitialAdPlayerR1Module then nil else fadeIn(p1.time, ReducedMotion, 0.4)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local NoUseStateResult: boolean = p1.advertiserLogo ~= nil and (p1.advertiserLogo ~= "" and not UseStateResult)
	local AutoJoin = if FFlagLuaAppInterstitialAdPlayerR1Module or not p1.secondsLeft then nil else UseLocalizationResult.AutoJoin
	local OnGoAdFree = if FFlagLuaAppInterstitialAdPlusUpsellModule then p1.onGoAdFree else nil
	local Element = if FFlagLuaAppInterstitialAdCreativeFieldsModule and (p1.title ~= nil or p1.displayUrl ~= nil) then ReactModule.createElement(View, {
		LayoutOrder = 2,
		testId = "interstitial-ad-player--end-card-heading",
		tag = "col align-x-center size-full-0 auto-y"
	}, {
		Title = if p1.title then ReactModule.createElement(Text, {
			LayoutOrder = 1,
			tag = "size-full-0 auto-y text-heading-small text-truncate-end text-align-x-center content-emphasis",
			Text = p1.title
		}) else nil,
		DisplayUrl = if p1.displayUrl then ReactModule.createElement(Text, {
			LayoutOrder = 2,
			tag = "size-full-0 auto-y text-body-medium text-truncate-end text-align-x-center content-default",
			Text = p1.displayUrl
		}) else nil
	}) else nil
	
	return ReactModule.createElement(View, {
		testId = "interstitial-ad-player--end-card",
		tag = "size-full",
		ZIndex = 3,
		backgroundStyle = {
			Color3 = UseTokensResult.Color.Common.Backdrop.Color3,
			Transparency = Transparency
		},
		ref = UseFocusRootResult
	}, {
		Image = if FFlagLuaAppInterstitialAdEndCardImageModule and p1.image ~= nil and p1.image ~= "" then ReactModule.createElement(BackgroundImage, { image = p1.image, onEvent = p1.onImage }) else nil,
		Back = ReactModule.createElement(View, {
			tag = "position-top-left anchor-top-left auto-xy padding-xlarge",
			ZIndex = 2
		}, {
			Back = ReactModule.createElement(OverMediaControlsModule.BackButton, { onActivated = p1.onBack })
		}),
		Center = ReactModule.createElement(View, {
			tag = "position-center-center anchor-center-center auto-xy",
			GroupTransparency = FadeInResult.GroupTransparency,
			Visible = FadeInResult.Visible
		}, {
			Column = ReactModule.createElement(View, {
				testId = "interstitial-ad-player--end-card-ad",
				tag = "col align-x-center gap-xlarge auto-y",
				Size = UDim2.fromOffset(288, 0)
			}, {
				Logo = if NoUseStateResult then ReactModule.createElement(Image, {
					LayoutOrder = 1,
					tag = "radius-medium",
					Size = UDim2.fromOffset(56, 56),
					Image = p1.advertiserLogo,
					ScaleType = Enum.ScaleType.Fit,
					onLoaded = function(AssetFetchStatus)
						-- upvalues: UseStateResult2 (copy)
						if AssetFetchStatus ~= Enum.AssetFetchStatus.Success then
							UseStateResult2(true)
						end
					end
				}) else nil,
				Name = if FFlagLuaAppInterstitialAdCreativeFieldsModule then Element else ReactModule.createElement(Text, {
					LayoutOrder = 2,
					tag = "size-full-0 auto-y text-heading-small text-truncate-end text-align-x-center content-emphasis",
					Text = p1.advertiserName
				}),
				Cta = if p1.hasClickThrough then ReactModule.createElement(Button, {
					LayoutOrder = 3,
					text = UseLocalizationResult.Cta,
					variant = ButtonVariant.Standard,
					size = InputSize.Medium,
					onActivated = p1.onBuy
				}) else nil
			})
		}),
		Bottom = if FFlagLuaAppInterstitialAdPlayerR1Module then ReactModule.createElement(View, {
			testId = "interstitial-ad-player--end-card-bottom",
			tag = "position-bottom-left anchor-bottom-left row flex-x-between align-y-center size-full-0 auto-y",
			padding = {
				bottom = UDim.new(0, UseTokensResult.Padding.XLarge),
				left = UDim.new(0, UseTokensResult.Padding.XLarge),
				right = UDim.new(0, UseTokensResult.Padding.XLarge)
			}
		}, {
			Ad = ReactModule.createElement(AdMenuModule.Menu, {
				LayoutOrder = 1,
				isOpen = p1.isMenuOpen == true,
				side = PopoverSide.Top,
				align = PopoverAlign.Start,
				onOpenOverlay = p1.onOpenOverlay,
				onClose = p1.onCloseOverlay,
				leadingItems = if FFlagLuaAppInterstitialAdPlusUpsellModule and OnGoAdFree then {
					{
						id = "GoAdFree",
						icon = "roblox-plus",
						text = UseLocalizationResult.GoAdFree
					}
				} else nil,
				onLeadingItemActivated = if FFlagLuaAppInterstitialAdPlusUpsellModule and OnGoAdFree then function(p2)
					-- upvalues: OnGoAdFree (copy)
					if p2 == "GoAdFree" then
						OnGoAdFree()
					end
				end else nil
			}, {
				Badge = if FFlagLuaAppInterstitialAdEndCardDesignReviewModule then ReactModule.createElement(View, {
					testId = "interstitial-ad-player--end-card-ad-badge",
					tag = "auto-xy radius-small",
					onActivated = p1.onToggleMenu
				}, {
					Badge = ReactModule.createElement(Badge, {
						testId = "interstitial-ad-player--end-card-ad-badge-label",
						text = UseLocalizationResult.Ad,
						icon = {
							name = "circle-i",
							position = IconPosition.Right,
							variant = IconVariant.Regular
						},
						variant = BadgeVariant.Standard,
						shape = BadgeShape.Box
					})
				}) else ReactModule.createElement(View, {
					testId = "interstitial-ad-player--end-card-ad-badge",
					tag = if FFlagLuaAppInterstitialAdPlayerR5Module then "row align-y-center gap-xsmall auto-xy padding-x-small padding-y-xxsmall radius-small bg-shift-200" else "row align-y-center gap-xsmall auto-xy padding-x-small padding-y-xxsmall radius-small bg-over-media-0",
					onActivated = p1.onToggleMenu
				}, {
					Label = ReactModule.createElement(Text, {
						LayoutOrder = 1,
						tag = "auto-xy text-label-small content-emphasis",
						Text = UseLocalizationResult.Ad
					}),
					Info = ReactModule.createElement(Icon, {
						LayoutOrder = 2,
						name = "circle-i",
						size = IconSize.XSmall,
						style = UseTokensResult.Color.Content.Emphasis
					})
				})
			}),
			Skip = ReactModule.createElement(Button, {
				LayoutOrder = 2,
				testId = "interstitial-ad-player--end-card-skip",
				text = UseLocalizationResult.SkipAd,
				variant = ButtonVariant.Emphasis,
				size = InputSize.Medium,
				onActivated = p1.onPlay
			})
		}) else ReactModule.createElement(View, {
			tag = "position-bottom-left anchor-bottom-left size-full-0 auto-y",
			GroupTransparency = FadeInResult1.GroupTransparency,
			Visible = FadeInResult1.Visible
		}, {
			Panel = ReactModule.createElement(View, {
				testId = "interstitial-ad-player--end-card-game",
				tag = "size-full-0 auto-y",
				backgroundStyle = UseTokensResult.Color.Surface.Surface_0,
				padding = {
					top = UDim.new(0, 48),
					bottom = UDim.new(0, UseTokensResult.Padding.XLarge),
					left = UDim.new(0, UseTokensResult.Padding.XLarge),
					right = UDim.new(0, UseTokensResult.Padding.XLarge)
				},
				layout = {
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, UseTokensResult.Gap.XLarge)
				}
			}, {
				Scrim = ReactModule.createElement("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0.2) }),
				Ad = ReactModule.createElement(View, { LayoutOrder = 1, tag = "row size-full-0 auto-y" }, {
					Badge = ReactModule.createElement(Badge, {
						text = UseLocalizationResult.Ad,
						variant = BadgeVariant.Standard,
						shape = BadgeShape.Box
					})
				}),
				Game = ReactModule.createElement(View, {
					LayoutOrder = 2,
					tag = "row align-y-center gap-medium size-full-0 auto-y"
				}, {
					Icon = ReactModule.createElement(Image, {
						LayoutOrder = 1,
						tag = "radius-medium bg-surface-200",
						Size = UDim2.fromOffset(48, 48),
						Image = string.format("rbxthumb://type=GameIcon&id=%d&w=150&h=150", p1.universeId)
					}),
					Info = ReactModule.createElement(View, { LayoutOrder = 2, tag = "col grow gap-xxsmall auto-y" }, {
						Name = if p1.gameName and p1.gameName ~= "" then ReactModule.createElement(Text, {
							LayoutOrder = 1,
							tag = "size-full-0 auto-y text-title-medium text-truncate-end text-align-x-left content-emphasis",
							Text = p1.gameName
						}) else nil,
						AutoJoin = if AutoJoin then ReactModule.createElement(Text, {
							LayoutOrder = 2,
							testId = "interstitial-ad-player--end-card-auto-join",
							tag = "size-full-0 auto-y text-body-medium text-truncate-end text-align-x-left content-default",
							Text = AutoJoin
						}) else nil
					}),
					Play = ReactModule.createElement(Button, {
						LayoutOrder = 3,
						text = UseLocalizationResult.Play,
						variant = ButtonVariant.Emphasis,
						size = InputSize.Medium,
						onActivated = p1.onPlay
					})
				})
			})
		}),
		MenuBackdrop = if FFlagLuaAppInterstitialAdPlayerR1Module and p1.isMenuOpen then ReactModule.createElement(AdMenuModule.Backdrop, {
			testId = "interstitial-ad-player--end-card-menu-backdrop",
			onClose = p1.onCloseOverlay
		}) else nil
	})
end
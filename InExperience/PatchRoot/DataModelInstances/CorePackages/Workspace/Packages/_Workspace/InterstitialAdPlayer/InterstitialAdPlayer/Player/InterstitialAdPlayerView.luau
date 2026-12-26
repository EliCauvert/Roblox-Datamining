-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 18.8ms ]]

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local VideoPlayerModule = require(Parent.VideoPlayer)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local ResponsiveModule = require(Parent.Responsive)
local _ = require(InterstitialAdPlayer.AdSession)
local EndCardModule = require(InterstitialAdPlayer.Components.EndCard)
local AdMenuModule = require(InterstitialAdPlayer.Components.AdMenu)
local OverMediaControlsModule = require(InterstitialAdPlayer.Components.OverMediaControls)
local PlaybackToggleIndicatorModule = require(InterstitialAdPlayer.Components.PlaybackToggleIndicator)
local _ = require(InterstitialAdPlayer.PlusUpsell)
local ReportAdDialogModule = require(InterstitialAdPlayer.Components.ReportAdDialog)
local ReportAdErrorBoundaryModule = require(InterstitialAdPlayer.Components.ReportAdErrorBoundary)
local WhyThisAdDialogModule = require(InterstitialAdPlayer.Components.WhyThisAdDialog)
local _ = require(InterstitialAdPlayer.types)
local FFlagLuaAppInterstitialAdPlusUpsellModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsell)
local Badge = FoundationModule.Badge
local IconButton = FoundationModule.IconButton
local Menu = FoundationModule.Menu
local Progress = FoundationModule.Progress
local View = FoundationModule.View
local BadgeShape = FoundationModule.Enums.BadgeShape
local BadgeVariant = FoundationModule.Enums.BadgeVariant
local InputSize = FoundationModule.Enums.InputSize
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide
local ProgressShape = FoundationModule.Enums.ProgressShape
local ProgressSize = FoundationModule.Enums.ProgressSize
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local UseTokensFunction = FoundationModule.Hooks.useTokens
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseMostRecentOrDefaultFocusBehaviorFunction = ReactFocusNavigationModule.useMostRecentOrDefaultFocusBehavior
local FFlagLuaAppInterstitialAdBadgeAfterFontsModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdBadgeAfterFonts)
local FFlagLuaAppInterstitialAdEndCardModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCard)
local FFlagLuaAppInterstitialAdPlayerR1Module = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR1)
local FFlagLuaAppInterstitialAdPlayerR5Module = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local FFlagLuaAppInterstitialAdVideoUsage = VideoPlayerModule.FFlagLuaAppInterstitialAdVideoUsage
local FFlagLuaAppStudioPrerollAdSimulationModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppStudioPrerollAdSimulation)
local _Vector2 = Vector2.new(320, 320)
local Properties = { Transparency = 0, Color3 = Color3.new(0, 0, 0) }
local InterstitialAd = if FFlagLuaAppInterstitialAdVideoUsage then Enum.InternalVideoUsage:FromName("InterstitialAd") else nil
local Ease = { duration = 0.4, easingStyle = Enum.EasingStyle.Sine }
local Ease1 = { duration = 0.18, easingStyle = Enum.EasingStyle.Sine }
local SelectionBehaviorInfo = {
	SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
	SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
	SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
	SelectionBehaviorRight = Enum.SelectionBehavior.Stop
}

local function usePlusUpsellReachable(): boolean --[[ Line: 82 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ResponsiveModule (copy)
	return ResponsiveModule.usePreferredInput() ~= ResponsiveModule.Input.Directional
end

local function InfoPanel(p1)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), FFlagLuaAppInterstitialAdPlayerR1Module (copy), FFlagLuaAppInterstitialAdPlusUpsellModule (copy), UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), ResponsiveModule (copy), ReactModule (copy), View (copy), FFlagLuaAppInterstitialAdPlayerR5Module (copy), FFlagLuaAppInterstitialAdBadgeAfterFontsModule (copy), Badge (copy), BadgeVariant (copy), BadgeShape (copy), IconButton (copy), InputSize (copy), AdMenuModule (copy), PopoverSide (copy), PopoverAlign (copy), Menu (copy), SelectionBehaviorInfo (copy), Progress (copy), ProgressShape (copy), ProgressSize (copy), OverMediaControlsModule (copy), usePlusUpsellReachable (copy)
	local UseTokensResult = UseTokensFunction()
	local View1 = p1.view
	local UseLocalizationResult = UseLocalizationFunction({
		Ad = "Feature.NativeAds.Label.Ad",
		SkipAd = "CoreScripts.Ads.Label.SkipAd",
		WhyThisAd = if FFlagLuaAppInterstitialAdPlayerR1Module then nil else "CoreScripts.Ads.Label.WhyThisAd",
		ReportAd = if FFlagLuaAppInterstitialAdPlayerR1Module then nil else "CoreScripts.Ads.Label.ReportAd",
		GoAdFree = if FFlagLuaAppInterstitialAdPlusUpsellModule then "CoreScripts.Ads.Action.GoAdFree" else nil,
		SkipIn = {
			"CoreScripts.Ads.Label.SkipIn",
			RBX_NUMBER = View1.secondsUntilSkip
		},
		SkipToGameIn = if FFlagLuaAppInterstitialAdPlayerR1Module then {
			"CoreScripts.Ads.Label.SkipToGameIn",
			RBX_NUMBER = View1.secondsUntilSkip
		} else nil
	})
	local UseFocusRootResult = if FFlagLuaAppInterstitialAdPlayerR1Module then nil else UseFocusRootFunction({
		isAutoFocusRoot = true,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isFocusable = View1.overlay == "Menu"
	})
	local List = if FFlagLuaAppInterstitialAdPlayerR1Module then nil else {
		{
			id = "WhyThisAd",
			icon = "circle-i",
			text = UseLocalizationResult.WhyThisAd
		},
		{
			id = "ReportAd",
			icon = "flag",
			text = UseLocalizationResult.ReportAd
		}
	}
	local UsePlusUpsellReachableResult = if FFlagLuaAppInterstitialAdPlusUpsellModule then usePlusUpsellReachable() else nil
	local v1 = nil
	
	if FFlagLuaAppInterstitialAdPlayerR1Module then
		v1 = if FFlagLuaAppInterstitialAdPlusUpsellModule and View1.offersPlusUpsell and UsePlusUpsellReachableResult then {
			id = "GoAdFree",
			icon = "roblox-plus",
			text = UseLocalizationResult.GoAdFree
		} else nil
	elseif List and FFlagLuaAppInterstitialAdPlusUpsellModule and View1.offersPlusUpsell and UsePlusUpsellReachableResult then
		table.insert(List, 1, {
			id = "GoAdFree",
			icon = "roblox-plus",
			text = UseLocalizationResult.GoAdFree
		})
	end
	return ReactModule.createElement(View, {
		tag = "position-bottom-left anchor-bottom-left size-full-0 auto-y",
		ZIndex = 2,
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
			Padding = UDim.new(0, UseTokensResult.Gap.Small)
		}
	}, {
		Scrim = ReactModule.createElement("UIGradient", {
			Rotation = 90,
			Transparency = if FFlagLuaAppInterstitialAdPlayerR5Module then NumberSequence.new(1, 0.2) else NumberSequence.new(1, 0.1)
		}),
		Top = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "row align-y-bottom gap-large size-full-0 auto-y"
		}, {
			Information = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = "row align-y-center grow gap-small auto-y"
			}, {
				Ad = if FFlagLuaAppInterstitialAdBadgeAfterFontsModule and not p1.controlsVisible then nil else ReactModule.createElement(Badge, {
					text = UseLocalizationResult.Ad,
					variant = BadgeVariant.Standard,
					shape = BadgeShape.Box
				})
			}),
			ActionRail = ReactModule.createElement(View, { LayoutOrder = 2, tag = "col auto-xy" }, {
				Mute = ReactModule.createElement(IconButton, {
					LayoutOrder = 1,
					testId = "interstitial-ad-player--mute",
					icon = if View1.muted then "speaker-slash" else "speaker",
					size = InputSize.Large,
					onActivated = p1.onToggleMute
				}),
				More = if FFlagLuaAppInterstitialAdPlayerR1Module then ReactModule.createElement(AdMenuModule.Menu, {
					LayoutOrder = 2,
					isOpen = View1.overlay == "Menu",
					side = PopoverSide.Left,
					align = PopoverAlign.End,
					onOpenOverlay = p1.onOpenOverlay,
					onClose = p1.onCloseOverlay,
					leadingItems = if v1 then { v1 } else nil,
					onLeadingItemActivated = if FFlagLuaAppInterstitialAdPlusUpsellModule then function(p2)
						-- upvalues: p1 (copy)
						if p2 == "GoAdFree" and p1.onOpenPlusUpsell then
							p1.onOpenPlusUpsell("menu")
						end
					end else nil
				}, {
					Button = ReactModule.createElement(IconButton, {
						testId = "interstitial-ad-player--more",
						icon = "three-dots-vertical",
						size = InputSize.Large,
						onActivated = p1.onToggleMenu
					})
				}) else ReactModule.createElement(Menu, {
					LayoutOrder = 2,
					ref = UseFocusRootResult,
					selectionGroup = SelectionBehaviorInfo,
					isOpen = View1.overlay == "Menu",
					items = List,
					size = InputSize.Large,
					side = PopoverSide.Left,
					align = PopoverAlign.End,
					onPressedOutside = p1.onCloseOverlay,
					onActivated = function(p2)
						-- upvalues: p1 (copy), FFlagLuaAppInterstitialAdPlusUpsellModule (upval)
						if p2 == "WhyThisAd" or p2 == "ReportAd" then
							p1.onOpenOverlay(p2)
							
							return
						end
						if FFlagLuaAppInterstitialAdPlusUpsellModule and p2 == "GoAdFree" and p1.onOpenPlusUpsell then
							p1.onOpenPlusUpsell("menu")
						end
					end
				}, {
					Button = ReactModule.createElement(IconButton, {
						testId = "interstitial-ad-player--more",
						icon = "three-dots-vertical",
						size = InputSize.Large,
						onActivated = p1.onToggleMenu
					})
				})
			})
		}),
		ProgressRow = ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "row align-y-center size-full-400"
		}, {
			Progress = ReactModule.createElement(Progress, {
				shape = ProgressShape.Bar,
				size = ProgressSize.Small,
				width = UDim.new(1, 0),
				value = p1.progress:map(function(Scale: number): number
					return Scale * 100
				end)
			})
		}),
		Actions = ReactModule.createElement(View, {
			LayoutOrder = 3,
			tag = {
				["row flex-x-between align-y-center size-full-0 auto-y"] = View1.hasClickThrough,
				["row align-x-right align-y-center size-full-0 auto-y"] = not View1.hasClickThrough
			}
		}, {
			ClickOut = if View1.hasClickThrough then ReactModule.createElement(OverMediaControlsModule.ClickOutButton, {
				logo = p1.advertiserLogo,
				ctaButtonType = p1.ctaButtonType,
				onActivated = p1.onClickOut
			}) else nil,
			Skip = if View1.isSkippable then ReactModule.createElement(OverMediaControlsModule.SkipButton, {
				text = if FFlagLuaAppInterstitialAdPlayerR1Module then if View1.canSkip then UseLocalizationResult.SkipAd else UseLocalizationResult.SkipToGameIn elseif View1.canSkip then UseLocalizationResult.SkipAd else UseLocalizationResult.SkipIn,
				isDisabled = not View1.canSkip,
				onActivated = p1.onSkip
			}) else nil
		})
	})
end

local function ReportAdFocusRoot(p1)
	-- upvalues: UseTokensFunction (copy), UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), ReactModule (copy), View (copy), StateLayerAffordance (copy)
	return ReactModule.createElement(View, {
		testId = "interstitial-ad-player--report-ad",
		tag = "size-full",
		ZIndex = 5,
		backgroundStyle = UseTokensFunction().Color.Common.Backdrop,
		onActivated = function() end,
		stateLayer = { affordance = StateLayerAffordance.None },
		selection = { Selectable = false },
		ref = UseFocusRootFunction({
			isAutoFocusRoot = true,
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp
		})
	}, p1.children)
end

return function(p1)
	-- upvalues: UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), FFlagLuaAppInterstitialAdEndCardModule (copy), UseMostRecentOrDefaultFocusBehaviorFunction (copy), FFlagLuaAppInterstitialAdPlusUpsellModule (copy), ResponsiveModule (copy), UseLocalizationFunction (copy), ReactModule (copy), View (copy), SelectionBehaviorInfo (copy), StateLayerAffordance (copy), PlaybackToggleIndicatorModule (copy), FFlagLuaAppInterstitialAdPlayerR5Module (copy), OverMediaControlsModule (copy), FFlagLuaAppInterstitialAdPlayerR1Module (copy), Ease (copy), Ease1 (copy), InfoPanel (copy), AdMenuModule (copy), _Vector2 (copy), Properties (copy), InterstitialAd (copy), EndCardModule (copy), WhyThisAdDialogModule (copy), ReportAdErrorBoundaryModule (copy), ReportAdFocusRoot (copy), ReportAdDialogModule (copy), FFlagLuaAppStudioPrerollAdSimulationModule (copy), usePlusUpsellReachable (copy)
	local View1 = p1.view
	local Video = p1.video
	local UseMostRecentOrDefaultFocusBehaviorResult, UseMostRecentOrDefaultFocusBehaviorResult2 = UseMostRecentOrDefaultFocusBehaviorFunction((UseFocusRootFunction({
		isAutoFocusRoot = true,
		shouldRestoreFocus = false,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
		isFocusable = if FFlagLuaAppInterstitialAdEndCardModule then if View1.overlay == nil then not View1.showsEndCard else View1.overlay == "Browser" and not View1.showsEndCard else View1.overlay == nil or View1.overlay == "Browser"
	})))
	local UsePlusUpsellReachableResult = if FFlagLuaAppInterstitialAdPlusUpsellModule then usePlusUpsellReachable() else nil
	local GoAdFree = if FFlagLuaAppInterstitialAdPlusUpsellModule then UseLocalizationFunction({ GoAdFree = "CoreScripts.Ads.Action.GoAdFree" }).GoAdFree else nil
	local IsUsePlusUpsellReachableResult = if FFlagLuaAppInterstitialAdPlusUpsellModule then View1.showsPlusUpsellChip == true and UsePlusUpsellReachableResult == true else nil
	
	if FFlagLuaAppInterstitialAdPlusUpsellModule then
		ReactModule.useEffect(function()
			-- upvalues: IsUsePlusUpsellReachableResult (copy), p1 (copy)
			if IsUsePlusUpsellReachableResult and p1.onPlusUpsellChipShown then
				p1.onPlusUpsellChipShown()
			end
		end, { IsUsePlusUpsellReachableResult, p1.onPlusUpsellChipShown })
	end
	local Element = ReactModule.createElement(View, {
		tag = "size-full",
		ZIndex = 2,
		Visible = p1.controlsVisible,
		ref = UseMostRecentOrDefaultFocusBehaviorResult2,
		selectionGroup = SelectionBehaviorInfo
	}, {
		TapToPause = ReactModule.createElement(View, {
			testId = "interstitial-ad-player--tap",
			tag = "size-full",
			ZIndex = 1,
			ref = UseMostRecentOrDefaultFocusBehaviorResult,
			onActivated = p1.onTogglePause,
			stateLayer = { affordance = StateLayerAffordance.None }
		}),
		PlaybackToggle = ReactModule.createElement(PlaybackToggleIndicatorModule, {
			isPlaying = not View1.userPaused,
			toggleCount = View1.toggleCount,
			startPauseButtonShows = if FFlagLuaAppInterstitialAdPlayerR5Module then View1.showsPauseButton == true else nil
		}),
		PauseButton = if FFlagLuaAppInterstitialAdPlayerR5Module then ReactModule.createElement(View, {
			tag = "position-center-center anchor-center-center auto-xy",
			ZIndex = 2,
			Visible = View1.showsPauseButton == true
		}, {
			Pause = ReactModule.createElement(OverMediaControlsModule.PauseButton, { fade = p1.pauseButtonFade })
		}) else nil,
		JoiningServer = if FFlagLuaAppInterstitialAdPlayerR1Module then nil else ReactModule.createElement(OverMediaControlsModule.Fade, {
			tag = "position-top-center anchor-top-center size-full-0 auto-y",
			visible = View1.showsJoiningServer,
			ease = Ease
		}, {
			JoiningServer = ReactModule.createElement(OverMediaControlsModule.JoiningServer)
		}),
		TopLeft = if FFlagLuaAppInterstitialAdPlayerR1Module then ReactModule.createElement(OverMediaControlsModule.Fade, {
			tag = "position-top-left anchor-top-left auto-xy padding-xlarge",
			visible = View1.showsBackButton == true,
			ease = Ease1
		}, {
			Back = ReactModule.createElement(OverMediaControlsModule.BackButton, { onActivated = p1.onBack })
		}) else ReactModule.createElement(OverMediaControlsModule.Fade, {
			tag = "position-top-left anchor-top-left auto-xy padding-xlarge",
			visible = View1.userPaused and View1.isActive,
			ease = Ease1
		}, {
			Back = ReactModule.createElement(OverMediaControlsModule.BackButton, { onActivated = p1.onBack })
		}),
		TopRight = if FFlagLuaAppInterstitialAdPlusUpsellModule and p1.onOpenPlusUpsell then ReactModule.createElement(OverMediaControlsModule.Fade, {
			tag = "position-top-right anchor-top-right auto-xy padding-xlarge",
			visible = IsUsePlusUpsellReachableResult == true,
			ease = Ease
		}, {
			Chip = ReactModule.createElement(OverMediaControlsModule.PlusUpsellChip, {
				text = GoAdFree,
				onActivated = function()
					-- upvalues: p1 (copy)
					p1.onOpenPlusUpsell("chip")
				end
			})
		}) else nil,
		Info = if View1.isActive then ReactModule.createElement(InfoPanel, p1) else nil,
		MenuBackdrop = if FFlagLuaAppInterstitialAdPlayerR1Module then if View1.overlay == "Menu" then ReactModule.createElement(AdMenuModule.Backdrop, {
			testId = "interstitial-ad-player--menu-backdrop",
			onClose = p1.onCloseOverlay
		}) else nil elseif View1.overlay == "Menu" then ReactModule.createElement(View, {
			testId = "interstitial-ad-player--menu-backdrop",
			tag = "size-full",
			ZIndex = 4,
			onActivated = p1.onCloseOverlay,
			stateLayer = { affordance = StateLayerAffordance.None },
			selection = { Selectable = false }
		}) else nil
	})
	local VideoSize = p1.videoSize
	local IsYBelow: boolean = VideoSize ~= nil and (_Vector2.X <= VideoSize.X and _Vector2.Y <= VideoSize.Y)
	
	return ReactModule.createElement(View, {
		tag = "size-full",
		onAbsoluteSizeChanged = p1.onScreenSize
	}, {
		Screen = ReactModule.createElement(View, { tag = "size-full", backgroundStyle = Properties }, {
			VideoBounds = ReactModule.createElement(View, {
				tag = "position-center-center anchor-center-center size-full",
				aspectRatio = {
					AspectRatio = p1.videoAspect,
					AspectType = Enum.AspectType.FitWithinMaxSize
				},
				onAbsoluteSizeChanged = p1.onVideoSize
			}, {
				Video = ReactModule.createElement(Video.Component, {
					loadImmediately = true,
					preservePlaybackPosition = true,
					showVideoWhenPaused = true,
					looped = false,
					video = Video.content,
					shouldStartPlayback = Video.shouldPlay,
					muted = Video.muted,
					internalVideoUsage = InterstitialAd,
					videoPlaybackStateRef = Video.playbackStateRef,
					Size = UDim2.fromScale(1, 1),
					ScaleType = Enum.ScaleType.Fit,
					onLoadingStateChanged = Video.onLoadingStateChanged,
					onVideoEnded = Video.onVideoEnded,
					onAspectRatioChanged = Video.onAspectRatioChanged
				})
			}),
			Controls = ReactModule.createElement(View, {
				tag = "position-center-center anchor-center-center",
				ZIndex = 2,
				Size = if IsYBelow and VideoSize then UDim2.fromOffset(VideoSize.X, VideoSize.Y) else UDim2.fromScale(1, 1)
			}, { Controls = Element })
		}),
		EndCard = if FFlagLuaAppInterstitialAdEndCardModule and View1.showsEndCard then ReactModule.createElement(View, {
			tag = "position-center-center anchor-center-center",
			ZIndex = 3,
			Size = if IsYBelow and VideoSize then UDim2.fromOffset(VideoSize.X, VideoSize.Y) else UDim2.fromScale(1, 1)
		}, {
			Card = ReactModule.createElement(EndCardModule, {
				advertiserName = p1.advertiserName,
				title = p1.endCardTitle,
				displayUrl = p1.displayUrl,
				advertiserLogo = p1.advertiserLogo,
				image = p1.endCardImage,
				onImage = p1.onEndCardImage,
				ctaButtonType = p1.ctaButtonType,
				hasClickThrough = View1.hasClickThrough,
				universeId = if FFlagLuaAppInterstitialAdPlayerR1Module then nil else p1.universeId,
				gameName = if FFlagLuaAppInterstitialAdPlayerR1Module then nil else p1.gameName,
				secondsLeft = if FFlagLuaAppInterstitialAdPlayerR1Module then nil else View1.endCardSecondsLeft,
				time = p1.endCardTime,
				onBuy = p1.onClickOut,
				onPlay = p1.onEndCardPlay,
				onBack = p1.onBack,
				isMenuOpen = if FFlagLuaAppInterstitialAdPlayerR1Module then View1.overlay == "Menu" else nil,
				isCovered = if FFlagLuaAppInterstitialAdPlayerR1Module then View1.overlay ~= nil and View1.overlay ~= "Browser" else nil,
				onToggleMenu = if FFlagLuaAppInterstitialAdPlayerR1Module then p1.onToggleMenu else nil,
				onOpenOverlay = if FFlagLuaAppInterstitialAdPlayerR1Module then p1.onOpenOverlay else nil,
				onCloseOverlay = if FFlagLuaAppInterstitialAdPlayerR1Module then p1.onCloseOverlay else nil,
				onGoAdFree = if FFlagLuaAppInterstitialAdPlayerR1Module and FFlagLuaAppInterstitialAdPlusUpsellModule and View1.offersPlusUpsell and UsePlusUpsellReachableResult and p1.onOpenPlusUpsell then function()
					-- upvalues: p1 (copy)
					p1.onOpenPlusUpsell("end_card")
				end else nil
			})
		}) else nil,
		WhyThisAd = if View1.overlay == "WhyThisAd" then ReactModule.createElement(WhyThisAdDialogModule, {
			advertiserName = p1.advertiserName,
			payerName = p1.payerName,
			learnMoreUrl = p1.learnMoreUrl,
			onLearnMore = p1.onOpenExternally,
			onClose = p1.onCloseOverlay
		}) else nil,
		ReportAd = if View1.overlay == "ReportAd" then ReactModule.createElement(ReportAdErrorBoundaryModule, { onError = p1.onCloseOverlay }, {
			Root = ReactModule.createElement(ReportAdFocusRoot, nil, {
				Dialog = ReactModule.createElement(ReportAdDialogModule, {
					illegalContentReportingUrl = p1.illegalContentReportingUrl,
					reportAbuse = p1.reportAbuse,
					reportAnalytics = if FFlagLuaAppStudioPrerollAdSimulationModule then p1.reportAnalytics else nil,
					onOpenExternally = p1.onOpenExternally,
					onClose = p1.onCloseOverlay
				})
			})
		}) else nil,
		EnterFade = ReactModule.createElement(View, {
			tag = "size-full",
			ZIndex = 10,
			backgroundStyle = p1.enterFade:map(function(A: number)
				-- upvalues: Properties (upval)
				return { Color3 = Properties.Color3, Transparency = 1 - A }
			end)
		})
	})
end
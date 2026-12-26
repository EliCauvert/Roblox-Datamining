-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.1ms ]]

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Progress = FoundationModule.Progress
local ProgressShape = FoundationModule.Enums.ProgressShape
local Badge = FoundationModule.Badge
local Icon = FoundationModule.Icon
local IconButton = FoundationModule.IconButton
local Text = FoundationModule.Text
local Enums = FoundationModule.Enums
local IconSize = Enums.IconSize
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local IsPioneerLaunchFunction = require(Parent.PioneerUtils).isPioneerLaunch
local TiltLockupModule = require(script.Parent.Components.TiltLockup)
local TiltLoadingScreenStatusPanelModule = require(script.Parent.Components.TiltLoadingScreenStatusPanel)
local FFlagTiltLoadingScreenConsoleHints = require(Parent.SharedFlags).FFlagTiltLoadingScreenConsoleHints
local FFlagTiltLoadingScreenNoRootCanvasGroup = require(Parent.SharedFlags).FFlagTiltLoadingScreenNoRootCanvasGroup
local FFlagTiltLoadingScreenCompactLandscapeKeyartModule = require(ProgressLoading.Flags.FFlagTiltLoadingScreenCompactLandscapeKeyart)
local FFlagTiltLoadingScreenDelayCancelButtonModule = require(ProgressLoading.Flags.FFlagTiltLoadingScreenDelayCancelButton)
local FFlagLoadingScreenRatingBadge = require(Parent.SharedFlags).FFlagLoadingScreenRatingBadge
local _ = require(script.Parent.Types)

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), FFlagTiltLoadingScreenConsoleHints (copy), FFlagTiltLoadingScreenNoRootCanvasGroup (copy), ReactModule (copy), View (copy), IsPioneerLaunchFunction (copy), FFlagTiltLoadingScreenDelayCancelButtonModule (copy), IconButton (copy), Enums (copy), Icon (copy), IconSize (copy), Text (copy), TiltLockupModule (copy), FFlagTiltLoadingScreenCompactLandscapeKeyartModule (copy), Badge (copy), TiltLoadingScreenStatusPanelModule (copy), FFlagLoadingScreenRatingBadge (copy), Progress (copy), ProgressShape (copy)
	local UseTokensResult = UseTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction({
		autoTranslate = "CoreScripts.TopBar.LoadingScreen.AutoTranslate",
		back = if FFlagTiltLoadingScreenConsoleHints then "CoreScripts.TopBar.Back" else nil
	})
	local Interpolated = if FFlagTiltLoadingScreenNoRootCanvasGroup then UseTokensResult.Color.Surface.Surface_0.Color3:Lerp(UseTokensResult.Color.Extended.Black.Black_50.Color3, 1 - UseTokensResult.Color.Extended.Black.Black_50.Transparency) else nil
	
	return ReactModule.createElement(View, {
		testId = "tilt-loading-screen-root",
		tag = {
			["size-full"] = true,
			["bg-surface-0"] = not FFlagTiltLoadingScreenNoRootCanvasGroup
		},
		backgroundStyle = if FFlagTiltLoadingScreenNoRootCanvasGroup then p1.chromeReveal:map(function(A: number)
			-- upvalues: Interpolated (copy)
			return { Color3 = Interpolated, Transparency = 1 - A }
		end) else nil,
		GroupTransparency = if FFlagTiltLoadingScreenNoRootCanvasGroup then nil else p1.chromeReveal:map(function(A: number): number
			return 1 - A
		end)
	}, {
		Overlay = if FFlagTiltLoadingScreenNoRootCanvasGroup then nil else ReactModule.createElement(View, {
			tag = "size-full",
			ZIndex = 0,
			backgroundStyle = UseTokensResult.Color.Extended.Black.Black_50
		}),
		SafeArea = if p1.showContent then ReactModule.createElement(View, {
			tag = "size-full",
			ZIndex = 1,
			testId = "tilt-loading-screen-safe-area",
			padding = {
				left = UDim.new(0, p1.safeAreaInsets.left),
				top = UDim.new(0, p1.safeAreaInsets.top),
				right = UDim.new(0, p1.safeAreaInsets.right),
				bottom = UDim.new(0, p1.safeAreaInsets.bottom)
			},
			Visible = if FFlagTiltLoadingScreenNoRootCanvasGroup then p1.chromeReveal:map(function(A: number): boolean
				return A >= 1
			end) else nil
		}, {
			CancelButton = if IsPioneerLaunchFunction() or p1.isDirectionalInput or FFlagTiltLoadingScreenDelayCancelButtonModule and not p1.showCancelButton then nil else ReactModule.createElement(View, {
				tag = "col align-x-left align-y-top size-full padding-xlarge",
				ZIndex = 2
			}, {
				Button = ReactModule.createElement(IconButton, {
					isCircular = true,
					testId = "tilt-loading-screen-cancel-button",
					icon = Enums.IconName.X,
					variant = Enums.ButtonVariant.Standard,
					size = Enums.InputSize.Large,
					onActivated = p1.onCancel
				})
			}),
			GamepadCancelHint = if IsPioneerLaunchFunction() or not p1.isDirectionalInput then nil else ReactModule.createElement(View, {
				tag = "col align-x-left align-y-bottom size-full padding-xlarge",
				ZIndex = 2,
				testId = "tilt-loading-screen-gamepad-cancel-hint"
			}, {
				Hint = ReactModule.createElement(View, {
					tag = "row align-y-center gap-small auto-xy padding-x-medium"
				}, {
					ButtonIcon = ReactModule.createElement(Icon, {
						LayoutOrder = 1,
						name = p1.gamepadCancelIcon,
						size = IconSize.Medium,
						style = UseTokensResult.Color.System.Contrast
					}),
					Label = ReactModule.createElement(Text, {
						LayoutOrder = 2,
						tag = "auto-xy text-title-large content-system-contrast",
						Text = UseLocalizationResult.back
					})
				})
			}),
			Layout = ReactModule.createElement(View, { tag = "col size-full", ZIndex = 1 }, {
				Content = ReactModule.createElement(View, {
					LayoutOrder = 1,
					tag = "col align-x-center align-y-center grow gap-large size-full-0 padding-x-xxlarge",
					testId = "tilt-loading-screen-lockup-slot"
				}, {
					Lockup = ReactModule.createElement(TiltLockupModule, {
						LayoutOrder = 1,
						gameName = if p1.gameData then p1.gameData.name else nil,
						creatorName = if p1.gameData then p1.gameData.creator else nil,
						isCreatorVerified = if p1.gameData then p1.gameData.verified else nil,
						thumbnailUrl = p1.thumbnailUrl,
						onThumbnailLoaded = p1.onThumbnailLoaded,
						animation = p1.animation,
						compactKeyart = if FFlagTiltLoadingScreenCompactLandscapeKeyartModule then p1.isCompactKeyart else nil
					}),
					AutoTranslate = if p1.isAutoTranslated then ReactModule.createElement(View, {
						LayoutOrder = 2,
						tag = "auto-xy",
						GroupTransparency = p1.animation.creator.reveal:map(function(A: number): number
							return 1 - A
						end)
					}, {
						Badge = ReactModule.createElement(Badge, {
							text = UseLocalizationResult.autoTranslate,
							variant = Enums.BadgeVariant.Neutral,
							shape = Enums.BadgeShape.Box,
							icon = {
								name = Enums.IconName.LanguageCharacters,
								size = Enums.IconSize.XSmall,
								position = Enums.IconPosition.Left
							}
						})
					}) else nil
				}),
				StatusPanel = ReactModule.createElement(TiltLoadingScreenStatusPanelModule, {
					LayoutOrder = 3,
					status = p1.statusPanel.status,
					statusText = p1.statusPanel.statusText,
					queuePosition = p1.statusPanel.queuePosition,
					queueTreatment = p1.statusPanel.queueTreatment,
					followUserId = p1.statusPanel.followUserId,
					isSubjectToChinaPolicies = p1.statusPanel.isSubjectToChinaPolicies,
					onAutoJoinNewServer = p1.statusPanel.onAutoJoinNewServer,
					onJoinNewServer = p1.statusPanel.onJoinNewServer,
					onJoinTheLine = p1.statusPanel.onJoinTheLine,
					onShowConnectionHealth = p1.statusPanel.onShowConnectionHealth,
					ratingDisplay = if FFlagLoadingScreenRatingBadge then p1.ratingDisplay else nil
				}),
				ProgressBar = if p1.statusPanel.queueTreatment == nil then ReactModule.createElement(View, {
					LayoutOrder = 4,
					testId = "tilt-loading-screen-progress-slot",
					tag = {
						["size-full-0 auto-y padding-x-medium padding-bottom-xlarge"] = p1.isMobile,
						["size-full-0 auto-y"] = not p1.isMobile
					}
				}, {
					Bar = ReactModule.createElement(Progress, {
						testId = "loading-screen-progress-bar",
						shape = ProgressShape.Bar
					})
				}) else nil
			})
		}) else nil
	})
end)
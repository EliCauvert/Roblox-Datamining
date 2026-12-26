-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.8ms ]]

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local FFlagLuaAppInterstitialAdShopLearnCtasModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdShopLearnCtas)
local FFlagLuaAppInterstitialAdPlayerR1Module = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR1)
local FFlagLuaAppInterstitialAdPlayerR5Module = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local Icon = FoundationModule.Icon
local Image = FoundationModule.Image
local Text = FoundationModule.Text
local View = FoundationModule.View
local IconSize = FoundationModule.Enums.IconSize
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Module = {}
local Transparency = if FFlagLuaAppInterstitialAdPlayerR1Module then 0.25 else nil
local Map = {
	[2] = "Feature.Catalog.Action.Buy",
	[3] = "Feature.Catalog.Label.Get",
	[4] = "Feature.Subscription.Action.Subscribe",
	[5] = "CoreScripts.Ads.Action.Watch"
}

if FFlagLuaAppInterstitialAdShopLearnCtasModule then
	Map[6] = "Feature.Avatar.Action.Shop"
	Map[7] = "CommonUI.Features.Action.LearnMore"
end
function Module.ctaLabelKey(p1)
	-- upvalues: Map (copy)
	return if p1 == nil or Map[p1] == nil then "CommonUI.Messages.Action.View" else Map[p1]
end

function Module.ClickOutButton(p1)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), Map (copy), FFlagLuaAppInterstitialAdPlayerR1Module (copy), FFlagLuaAppInterstitialAdPlayerR5Module (copy), ReactModule (copy), View (copy), Transparency (copy), Image (copy), Text (copy), Icon (copy), IconSize (copy)
	local UseTokensResult = UseTokensFunction()
	local CtaButtonType = p1.ctaButtonType
	local UseLocalizationResult = UseLocalizationFunction({
		Label = if CtaButtonType == nil or Map[CtaButtonType] == nil then "CommonUI.Messages.Action.View" else Map[CtaButtonType]
	})
	local v1 = nil
	local Callback = nil
	local Logo = nil
	
	if not FFlagLuaAppInterstitialAdPlayerR1Module or FFlagLuaAppInterstitialAdPlayerR5Module then
		v1, Callback = ReactModule.useState(false)
		Logo = p1.logo
	end
	local NoV21 = if FFlagLuaAppInterstitialAdPlayerR5Module then Logo ~= nil and (Logo ~= "" and not v1) else nil
	
	return ReactModule.createElement(View, {
		LayoutOrder = 1,
		testId = "interstitial-ad-player--click-out",
		tag = if FFlagLuaAppInterstitialAdPlayerR1Module then if NoV21 then "row align-y-center gap-small size-0-1000 auto-x padding-left-medium padding-right-large radius-medium" else "row align-y-center gap-small size-0-1000 auto-x padding-x-large radius-medium" else "row align-y-center gap-small size-0-800 auto-x padding-x-small radius-medium bg-over-media-0",
		backgroundStyle = if FFlagLuaAppInterstitialAdPlayerR1Module then {
			Color3 = UseTokensResult.Color.OverMedia.OverMedia_0.Color3,
			Transparency = Transparency
		} else nil,
		onActivated = p1.onActivated
	}, {
		Logo = if FFlagLuaAppInterstitialAdPlayerR1Module and not FFlagLuaAppInterstitialAdPlayerR5Module then nil elseif Logo == nil or Logo == "" or v1 then nil else ReactModule.createElement(Image, {
			LayoutOrder = 0,
			tag = if FFlagLuaAppInterstitialAdPlayerR5Module then "size-500 radius-small clip" else "size-400 radius-small clip",
			Image = Logo,
			onLoaded = function(AssetFetchStatus)
				-- upvalues: Callback (ref)
				if AssetFetchStatus ~= Enum.AssetFetchStatus.Success then
					Callback(true)
				end
			end
		}),
		Label = ReactModule.createElement(Text, {
			LayoutOrder = 1,
			tag = if FFlagLuaAppInterstitialAdPlayerR5Module then "auto-xy text-label-medium content-emphasis" else "auto-xy text-label-small content-emphasis",
			Text = UseLocalizationResult.Label
		}),
		Chevron = if FFlagLuaAppInterstitialAdPlayerR1Module then nil else ReactModule.createElement(Icon, {
			LayoutOrder = 2,
			name = "chevron-large-right",
			size = IconSize.Small,
			style = UseTokensResult.Color.Content.Emphasis
		})
	})
end

function Module.PlusUpsellChip(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy), FFlagLuaAppInterstitialAdPlayerR1Module (copy), Transparency (copy), Icon (copy), IconSize (copy), Text (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(View, {
		testId = "interstitial-ad-player--plus-upsell-chip",
		tag = if FFlagLuaAppInterstitialAdPlayerR1Module then "row align-y-center gap-small size-0-1000 auto-x padding-left-medium padding-right-large radius-circle" else "row align-y-center gap-small size-0-800 auto-x padding-x-medium radius-circle bg-over-media-0",
		backgroundStyle = if FFlagLuaAppInterstitialAdPlayerR1Module then {
			Color3 = UseTokensResult.Color.OverMedia.OverMedia_0.Color3,
			Transparency = Transparency
		} else nil,
		onActivated = p1.onActivated
	}, {
		Mark = ReactModule.createElement(Icon, {
			LayoutOrder = 1,
			name = "roblox-plus",
			size = if FFlagLuaAppInterstitialAdPlayerR1Module then IconSize.Medium else IconSize.Small,
			style = UseTokensResult.Color.Content.Emphasis
		}),
		Label = ReactModule.createElement(Text, {
			LayoutOrder = 2,
			tag = "auto-xy text-label-medium content-emphasis",
			Text = p1.text
		})
	})
end

local function ignoreTap() end

function Module.SkipButton(p1)
	-- upvalues: FFlagLuaAppInterstitialAdPlayerR1Module (copy), UseTokensFunction (copy), ReactModule (copy), View (copy), FFlagLuaAppInterstitialAdPlayerR5Module (copy), Transparency (copy), Text (copy), ignoreTap (copy), StateLayerAffordance (copy)
	local UseTokensResult = if FFlagLuaAppInterstitialAdPlayerR1Module then UseTokensFunction() else nil
	local Element = ReactModule.createElement(View, {
		LayoutOrder = if FFlagLuaAppInterstitialAdPlayerR5Module then nil else 2,
		testId = if FFlagLuaAppInterstitialAdPlayerR1Module and not FFlagLuaAppInterstitialAdPlayerR5Module then "interstitial-ad-player--skip" else nil,
		tag = if FFlagLuaAppInterstitialAdPlayerR1Module then "row align-y-center size-0-1000 auto-x padding-x-large radius-medium" else "row align-y-center size-0-800 auto-x padding-x-medium radius-medium bg-over-media-0",
		backgroundStyle = if FFlagLuaAppInterstitialAdPlayerR1Module and UseTokensResult then {
			Color3 = UseTokensResult.Color.OverMedia.OverMedia_0.Color3,
			Transparency = Transparency
		} else nil,
		GroupTransparency = if FFlagLuaAppInterstitialAdPlayerR1Module and not FFlagLuaAppInterstitialAdPlayerR5Module then 0 elseif p1.isDisabled then 0.5 else 0,
		onActivated = if FFlagLuaAppInterstitialAdPlayerR5Module or p1.isDisabled then nil else p1.onActivated
	}, {
		Label = ReactModule.createElement(Text, {
			tag = if FFlagLuaAppInterstitialAdPlayerR5Module then "auto-xy text-label-medium content-emphasis" else "auto-xy text-label-small content-emphasis",
			Text = p1.text
		})
	})
	
	if FFlagLuaAppInterstitialAdPlayerR5Module then
		return ReactModule.createElement(View, {
			LayoutOrder = 2,
			testId = "interstitial-ad-player--skip",
			tag = "auto-xy radius-medium",
			onActivated = if p1.isDisabled then ignoreTap else p1.onActivated,
			stateLayer = if p1.isDisabled then { affordance = StateLayerAffordance.None } else nil,
			selection = { Selectable = not p1.isDisabled }
		}, { Pill = Element })
	else
		return Element
	end
end

function Module.PauseButton(p1)
	-- upvalues: UseTokensFunction (copy), UsePreferencesFunction (copy), ReactModule (copy), View (copy), Transparency (copy), Icon (copy), IconSize (copy)
	local UseTokensResult = UseTokensFunction()
	local ReducedMotion = UsePreferencesFunction().reducedMotion
	
	return ReactModule.createElement(View, {
		testId = "interstitial-ad-player--pause",
		tag = "row align-x-center align-y-center size-1200 radius-circle",
		GroupTransparency = if p1.fade and not ReducedMotion then p1.fade else nil,
		backgroundStyle = {
			Color3 = UseTokensResult.Color.OverMedia.OverMedia_0.Color3,
			Transparency = Transparency
		}
	}, {
		Glyph = ReactModule.createElement(Icon, {
			name = "pause-large",
			size = IconSize.XLarge,
			style = UseTokensResult.Color.Content.Emphasis
		})
	})
end

function Module.JoiningServer()
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), ReactModule (copy), View (copy), Text (copy)
	local UseTokensResult = UseTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction({ JoiningServer = "InGame.ConnectionError.Joining" })
	
	return ReactModule.createElement(View, {
		tag = "row align-x-center padding-top-xlarge",
		Size = UDim2.new(1, 0, 0, 80),
		backgroundStyle = UseTokensResult.Color.Surface.Surface_0
	}, {
		Scrim = ReactModule.createElement("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0.2, 1) }),
		Label = ReactModule.createElement(Text, {
			tag = "auto-xy text-label-small content-emphasis",
			Text = UseLocalizationResult.JoiningServer
		})
	})
end

function Module.BackButton(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy), FFlagLuaAppInterstitialAdPlayerR1Module (copy), Transparency (copy), Icon (copy), IconSize (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(View, {
		tag = if FFlagLuaAppInterstitialAdPlayerR1Module then "row align-x-center align-y-center size-1000 radius-circle" else "row align-x-center align-y-center size-1000 radius-circle bg-over-media-0",
		backgroundStyle = if FFlagLuaAppInterstitialAdPlayerR1Module then {
			Color3 = UseTokensResult.Color.OverMedia.OverMedia_0.Color3,
			Transparency = Transparency
		} else nil,
		onActivated = p1.onActivated
	}, {
		Chevron = ReactModule.createElement(Icon, {
			name = "chevron-large-left",
			size = IconSize.Large,
			style = UseTokensResult.Color.Content.Emphasis
		})
	})
end

function Module.Fade(p1)
	-- upvalues: UsePreferencesFunction (copy), ReactOtterModule (copy), ReactModule (copy), View (copy)
	local ReducedMotion = UsePreferencesFunction().reducedMotion
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(if p1.visible then 1 else 0)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), ReducedMotion (copy), ReactOtterModule (upval), UseAnimatedBindingResult2 (copy)
		local A: number = if p1.visible then 1 else 0
		UseAnimatedBindingResult2(if ReducedMotion then ReactOtterModule.instant(A) else ReactOtterModule.ease(A, p1.ease))
	end, { p1.visible, p1.ease, ReducedMotion })
	
	return ReactModule.createElement(View, {
		ZIndex = 2,
		tag = p1.tag,
		GroupTransparency = UseAnimatedBindingResult:map(function(A: number): number
			return 1 - A
		end),
		Visible = UseAnimatedBindingResult:map(function(A: number): boolean
			return A > 0
		end)
	}, p1.children)
end

return Module
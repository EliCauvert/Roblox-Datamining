-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local FFlagLuaAppInterstitialAdPlayerR5Module = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local Icon = FoundationModule.Icon
local View = FoundationModule.View
local IconSize = FoundationModule.Enums.IconSize
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local XOffset: number = if FFlagLuaAppInterstitialAdPlayerR5Module then 48 else 64
local Transparency = if FFlagLuaAppInterstitialAdPlayerR5Module then 0.25 else nil
local Config = { frequency = 4, dampingRatio = 1 }
local Data = { duration = 0.15, easingStyle = Enum.EasingStyle.Quad }

return function(p1)
	-- upvalues: UseTokensFunction (copy), UsePreferencesFunction (copy), ReactModule (copy), ReactOtterModule (copy), FFlagLuaAppInterstitialAdPlayerR5Module (copy), Config (copy), Data (copy), View (copy), XOffset (copy), Transparency (copy), Icon (copy), IconSize (copy)
	local UseTokensResult = UseTokensFunction()
	local ReducedMotion = UsePreferencesFunction().reducedMotion
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0)
	local UseRefResult = if FFlagLuaAppInterstitialAdPlayerR5Module then ReactModule.useRef(p1.startPauseButtonShows) else nil
	
	if UseRefResult then
		UseRefResult.current = p1.startPauseButtonShows
	end
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult (copy), UseStateResult2 (copy), ReducedMotion (copy), ReactOtterModule (upval), Config (upval), UseAnimatedBindingResult2 (copy), Data (upval)
		if p1.toggleCount == 0 then return end
		if UseRefResult and UseRefResult.current then
			UseStateResult2(false)
			
			return
		end
		UseStateResult2(true)
		UseAnimatedBindingResult2(if ReducedMotion then ReactOtterModule.instant(1) else ReactOtterModule.spring(1, Config))
		local DelayedThread = task.delay(0.8, function()
			-- upvalues: ReducedMotion (upval), ReactOtterModule (upval), Data (upval), UseAnimatedBindingResult2 (upval)
			UseAnimatedBindingResult2(if ReducedMotion then ReactOtterModule.instant(0) else ReactOtterModule.ease(0, Data))
		end)
		local DelayedThread1 = task.delay(0.9500000000000001, function()
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2(false)
		end)
		
		return function()
			-- upvalues: DelayedThread (copy), DelayedThread1 (copy)
			task.cancel(DelayedThread)
			task.cancel(DelayedThread1)
		end
	end, { p1.toggleCount, ReducedMotion })
	
	if UseStateResult then
		return ReactModule.createElement(View, {
			tag = "position-center-center anchor-center-center",
			ZIndex = 3,
			testId = if FFlagLuaAppInterstitialAdPlayerR5Module then "interstitial-ad-player--playback-toggle" else nil,
			Size = UDim2.fromOffset(XOffset, XOffset),
			scale = UseAnimatedBindingResult:map(function(Scale: number): number
				return Scale * 0.25 + 0.75
			end)
		}, {
			Circle = ReactModule.createElement(View, {
				tag = if FFlagLuaAppInterstitialAdPlayerR5Module then "row align-x-center align-y-center size-full radius-circle clip" else "row align-x-center align-y-center size-full radius-circle clip bg-over-media-0",
				backgroundStyle = if FFlagLuaAppInterstitialAdPlayerR5Module then {
					Color3 = UseTokensResult.Color.OverMedia.OverMedia_0.Color3,
					Transparency = Transparency
				} else nil,
				GroupTransparency = UseAnimatedBindingResult:map(function(A: number): number
					return 1 - A
				end)
			}, {
				Glyph = ReactModule.createElement(Icon, {
					name = if p1.isPlaying then "pause-large" else "play-large",
					size = if FFlagLuaAppInterstitialAdPlayerR5Module then IconSize.XLarge else IconSize.Large,
					style = UseTokensResult.Color.Content.Emphasis
				})
			})
		})
	else
		return nil
	end
end
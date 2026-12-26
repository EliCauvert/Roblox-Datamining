-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local MomentContextModule = require(script.Parent.MomentContext)
local PlayButtonMuteToggleModule = require(script.Parent.PlayButtonMuteToggle)
local PlaybackToggleIndicatorLayoutModule = require(script.Parent.PlaybackToggleIndicatorLayout)
local GetFeedMuteVariantModule = require(Moments.Components.FeedMuteToggle.getFeedMuteVariant)
local PlaybackToggleIndicatorMachineModule = require(script.Parent.playbackToggleIndicatorMachine)
local UseIsPlayingModule = require(Moments.Hooks.useIsPlaying)
local UseSignalStateFunction = SignalsReactModule.useSignalState
local Icon = FoundationModule.Icon
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local CircleSize = PlaybackToggleIndicatorLayoutModule.CIRCLE_SIZE
local Config = { frequency = 4, dampingRatio = 1 }
local Data = { duration = 0.15, easingStyle = Enum.EasingStyle.Quad }
local Zindex = PlaybackToggleIndicatorLayoutModule.ZINDEX

local function defaultSchedule(p1: number, p2)
	local DelayedThread = task.delay(p1 / 1000, p2)
	
	return function()
		-- upvalues: DelayedThread (copy)
		task.cancel(DelayedThread)
	end
end

return function(p1)
	-- upvalues: MomentContextModule (copy), UseTokensFunction (copy), UsePreferencesFunction (copy), ReactModule (copy), ReactOtterModule (copy), UseIsPlayingModule (copy), SignalsModule (copy), UseSignalStateFunction (copy), Config (copy), Data (copy), defaultSchedule (copy), PlaybackToggleIndicatorMachineModule (copy), View (copy), CircleSize (copy), Zindex (copy), Icon (copy), IconName (copy), IconSize (copy), GetFeedMuteVariantModule (copy), PlayButtonMuteToggleModule (copy)
	local Controller = MomentContextModule.useMoment().controller
	local UseTokensResult = UseTokensFunction()
	local ReducedMotion = UsePreferencesFunction().reducedMotion
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0)
	local UseIsPlayingModuleResult = UseIsPlayingModule()
	local UseSignalStateResult = UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Controller (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: Controller (upval)
			return if Controller == nil then "Idle" else Controller.getState(p2).readiness
		end)
	end, { Controller })))
	local UseRefResult = ReactModule.useRef(nil)
	
	function UseRefResult.current(p2)
		-- upvalues: ReducedMotion (copy), ReactOtterModule (upval), Config (upval), Data (upval), UseAnimatedBindingResult2 (copy)
		UseAnimatedBindingResult2(if ReducedMotion then ReactOtterModule.instant(if p2 == "enter" then 1 else 0) elseif p2 == "enter" then ReactOtterModule.spring(1, Config) else ReactOtterModule.ease(0, Data))
	end
	
	local UseRefResult1 = ReactModule.useRef(nil)
	UseRefResult1.current = p1.scheduleOverride or defaultSchedule
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: PlaybackToggleIndicatorMachineModule (upval), UseRefResult1 (copy), UseStateResult2 (copy), UseRefResult (copy)
		return PlaybackToggleIndicatorMachineModule({ dwellMs = 800, exitDurationMs = 150 }, {
			schedule = function(p2, p3)
				-- upvalues: UseRefResult1 (upval)
				return UseRefResult1.current(p2, p3)
			end,
			setMounted = UseStateResult2,
			animate = function(p2)
				-- upvalues: UseRefResult (upval)
				UseRefResult.current(p2)
			end
		})
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		return function()
			-- upvalues: UseMemoResult (upval)
			UseMemoResult.dispose()
		end
	end, { UseMemoResult })
	ReactModule.useEffect(function()
		-- upvalues: Controller (copy), SignalsModule (upval), UseMemoResult (copy)
		if Controller == nil then return end
		local UserToggleNonce = nil
		
		return (SignalsModule.createEffect(function(p2)
			-- upvalues: Controller (upval), UserToggleNonce (ref), UseMemoResult (upval)
			local UserToggleNonce1 = Controller.getUserToggleNonce(p2)
			
			if UserToggleNonce == nil then
				UserToggleNonce = UserToggleNonce1
				
				return
			end
			if UserToggleNonce1 ~= UserToggleNonce then
				UserToggleNonce = UserToggleNonce1
				UseMemoResult.notifyUserToggle()
			end
		end))
	end, { Controller, UseMemoResult })
	local NoUseIsPlayingModuleResult: boolean = UseSignalStateResult == "Ready" and not UseIsPlayingModuleResult
	
	if UseStateResult or NoUseIsPlayingModuleResult then
		return ReactModule.createElement(View, {
			tag = "position-center-center anchor-center-center",
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(CircleSize, CircleSize),
			scale = UseAnimatedBindingResult:map(function(Scale: number): number
				-- upvalues: NoUseIsPlayingModuleResult (copy)
				return if NoUseIsPlayingModuleResult then 1 else Scale * 0.25 + 0.75
			end),
			ZIndex = Zindex
		}, {
			Circle = ReactModule.createElement(View, {
				tag = "row align-x-center align-y-center size-full radius-circle clip bg-over-media-0",
				GroupTransparency = UseAnimatedBindingResult:map(function(A: number): number
					-- upvalues: NoUseIsPlayingModuleResult (copy)
					return if NoUseIsPlayingModuleResult then 0 else 1 - A
				end)
			}, {
				Glyph = ReactModule.createElement(Icon, {
					name = if UseIsPlayingModuleResult then IconName.PauseLarge else IconName.PlayLarge,
					size = IconSize.Large,
					style = UseTokensResult.Color.Content.Emphasis
				})
			}),
			MuteToggle = if GetFeedMuteVariantModule() == "PlayButton" and NoUseIsPlayingModuleResult then ReactModule.createElement(PlayButtonMuteToggleModule) else nil
		})
	else
		return nil
	end
end
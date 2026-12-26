-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ComponentsModule = require(Parent.DictationCore.Components)
local ReactOtterModule = require(Parent.ReactOtter)
local IconButton = FoundationModule.IconButton
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize
local UseTokensFunction = FoundationModule.Hooks.useTokens
local EasingStyle = { 0.37, 0, 0.63, 1 }

local function useSecondsLeft(CountdownSeconds)
	-- upvalues: ReactModule (copy)
	local Value = if CountdownSeconds == nil then nil else CountdownSeconds:getValue()
	local UseStateResult, UseStateResult2 = ReactModule.useState(Value)
	ReactModule.useEffect(function()
		-- upvalues: CountdownSeconds (copy), UseStateResult2 (copy), ReactModule (upval)
		if CountdownSeconds == nil then
			UseStateResult2(nil)
			
			return nil
		else
			UseStateResult2(CountdownSeconds:getValue())
			
			return ReactModule.__subscribeToBinding(CountdownSeconds, UseStateResult2)
		end
	end, { CountdownSeconds })
	
	return UseStateResult
end

local function usePulse(Enabled)
	-- upvalues: ReactOtterModule (copy), ReactModule (copy), EasingStyle (copy)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0)
	ReactModule.useEffect(function()
		-- upvalues: Enabled (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), EasingStyle (upval)
		if not Enabled then
			UseAnimatedBindingResult2((ReactOtterModule.instant(0)))
			
			return nil
		end
		local Data = { duration = 0.5, easingStyle = EasingStyle }
		local DelayedThreads = {}
		
		for i = 0, 2 do
			local Delay = i * 1
			table.insert(DelayedThreads, task.delay(Delay, function()
				-- upvalues: UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), Data (copy)
				UseAnimatedBindingResult2((ReactOtterModule.ease(1, Data)))
			end))
			table.insert(DelayedThreads, task.delay(Delay + 0.5, function()
				-- upvalues: UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), Data (copy)
				UseAnimatedBindingResult2((ReactOtterModule.ease(0, Data)))
			end))
		end
		return function()
			-- upvalues: DelayedThreads (copy)
			for _, DelayedThread in DelayedThreads do
				pcall(task.cancel, DelayedThread)
			end
		end
	end, { Enabled })
	
	return UseAnimatedBindingResult
end

return function(Frame)
	-- upvalues: UseTokensFunction (copy), useSecondsLeft (copy), usePulse (copy), ReactModule (copy), View (copy), IconButton (copy), IconName (copy), InputSize (copy), ButtonVariant (copy), ComponentsModule (copy), Text (copy)
	local UseTokensResult = UseTokensFunction()
	local UseSecondsLeftResult: number = useSecondsLeft(Frame.countdownSeconds)
	local UseSecondsLeftResultDelta = if Frame.isRecording and UseSecondsLeftResult ~= nil and UseSecondsLeftResult > 1 and UseSecondsLeftResult <= 4 then UseSecondsLeftResult - 1 else nil
	local IsUseSecondsLeftResultBelow: boolean = Frame.isRecording and (UseSecondsLeftResult ~= nil and (UseSecondsLeftResult >= 1 and UseSecondsLeftResult <= 3))
	local UsePulseResult = usePulse(IsUseSecondsLeftResultBelow)
	local Shift400 = UseTokensResult.Color.Shift.Shift_400
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UsePulseResult (copy), Shift400 (copy)
		return UsePulseResult:map(function(Scale)
			-- upvalues: Shift400 (upval)
			return {
				Color3 = Shift400.Color3,
				Transparency = 1 - Scale * (1 - Shift400.Transparency)
			}
		end)
	end, { UsePulseResult, Shift400 })
	
	return ReactModule.createElement(View, {
		LayoutOrder = Frame.LayoutOrder,
		tag = {
			["row align-y-center gap-xsmall"] = true,
			["size-full-0 auto-y"] = Frame.fillsWidth,
			["auto-xy"] = not Frame.fillsWidth
		}
	}, {
		Cancel = ReactModule.createElement(IconButton, {
			LayoutOrder = 1,
			isCircular = true,
			testId = "ChatComposer.Dictation.Cancel",
			icon = IconName.X,
			onActivated = Frame.onCancel,
			size = InputSize.Small,
			variant = ButtonVariant.Standard
		}),
		Waveform = ReactModule.createElement(View, {
			LayoutOrder = 2,
			Size = if Frame.fillsWidth then UDim2.fromOffset(0, UseTokensResult.Size.Size_600) else UDim2.fromOffset(UseTokensResult.Size.Size_2800, UseTokensResult.Size.Size_600),
			tag = if Frame.fillsWidth then "fill" else nil
		}, {
			Bars = ReactModule.createElement(ComponentsModule.Waveform, {
				isActive = Frame.isRecording,
				audioDeviceInput = Frame.audioDeviceInput
			})
		}),
		Stop = ReactModule.createElement(View, { LayoutOrder = 3, tag = "auto-xy" }, {
			Button = if UseSecondsLeftResultDelta == nil then ReactModule.createElement(IconButton, {
				isCircular = true,
				testId = "ChatComposer.Dictation.Stop",
				icon = IconName.StopSmall,
				isDisabled = not Frame.isRecording,
				onActivated = Frame.onStop,
				size = InputSize.Small,
				variant = ButtonVariant.Standard
			}) else ReactModule.createElement(View, {
				tag = "row align-x-center align-y-center radius-circle",
				testId = "ChatComposer.Dictation.Stop",
				Size = UDim2.fromOffset(UseTokensResult.Size.Size_800, UseTokensResult.Size.Size_800),
				backgroundStyle = UseTokensResult.Color.ActionStandard.Background,
				onActivated = Frame.onStop,
				selection = { Selectable = true }
			}, {
				Seconds = ReactModule.createElement(Text, {
					tag = "auto-xy text-title-medium",
					testId = "ChatComposer.Dictation.Countdown",
					Text = tostring(UseSecondsLeftResultDelta),
					textStyle = UseTokensResult.Color.ActionStandard.Foreground
				})
			}),
			Pulse = if IsUseSecondsLeftResultBelow then ReactModule.createElement(View, {
				ZIndex = 2,
				tag = "radius-circle",
				testId = "ChatComposer.Dictation.StopPulse",
				Size = UDim2.fromOffset(UseTokensResult.Size.Size_800, UseTokensResult.Size.Size_800),
				backgroundStyle = UseMemoResult
			}) else nil
		}),
		Send = ReactModule.createElement(IconButton, {
			LayoutOrder = 4,
			isCircular = true,
			testId = "ChatComposer.Dictation.Send",
			icon = IconName.ArrowWideShortUp,
			isDisabled = Frame.isSendDisabled,
			onActivated = Frame.onSend,
			size = InputSize.Small,
			variant = ButtonVariant.Emphasis
		})
	})
end
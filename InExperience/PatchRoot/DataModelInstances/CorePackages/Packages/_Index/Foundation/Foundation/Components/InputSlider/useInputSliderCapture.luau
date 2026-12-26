-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local UseSliderCaptureModule = require(Foundation.Components.InternalSlider.useSliderCapture)
local _ = require(Foundation.Utility.Input.InputMode)
local OnChangeCallbackReasonModule = require(Foundation.Enums.OnChangeCallbackReason)

return function(p1)
	-- upvalues: ReactModule (copy), OnChangeCallbackReasonModule (copy), UseSliderCaptureModule (copy)
	local UseRefResult = ReactModule.useRef(0)
	local UseSliderCaptureModuleResult = UseSliderCaptureModule({
		thumbCount = 1,
		isVertical = false,
		isListeningForCaptureKeys = false,
		getValue = p1.getValue,
		onStep = ReactModule.useCallback(function(_, A: number)
			-- upvalues: p1 (copy), OnChangeCallbackReasonModule (upval)
			if p1.step == nil then
				local Value: number = p1.getValue()
				A = math.clamp(Value + math.sign(A - Value) * 1, p1.range.Min, p1.range.Max)
			end
			p1.changeValue(A, OnChangeCallbackReasonModule.Keyboard)
		end, { p1.getValue, p1.changeValue, p1.step, p1.range }),
		range = p1.range,
		step = p1.step or 1,
		isDisabled = p1.isDisabled,
		lastInputMode = p1.lastInputMode,
		onExit = ReactModule.useCallback(function()
			-- upvalues: p1 (copy), UseRefResult (copy), OnChangeCallbackReasonModule (upval)
			p1.changeValue(UseRefResult.current, OnChangeCallbackReasonModule.Keyboard)
		end, { p1.changeValue })
	})
	ReactModule.useEffect(function()
		-- upvalues: UseSliderCaptureModuleResult (copy), p1 (copy)
		if UseSliderCaptureModuleResult.isCaptured and p1.isFocused then
			UseSliderCaptureModuleResult.endCapture()
		end
	end, {
		UseSliderCaptureModuleResult.isCaptured,
		p1.isFocused,
		UseSliderCaptureModuleResult.endCapture
	})
	
	return {
		isCaptured = UseSliderCaptureModuleResult.isCaptured,
		startCapture = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy), p1 (copy), UseSliderCaptureModuleResult (copy)
			UseRefResult.current = p1.getValue()
			UseSliderCaptureModuleResult.startCapture()
		end, { p1.getValue, UseSliderCaptureModuleResult.startCapture }),
		commitCapture = UseSliderCaptureModuleResult.endCapture,
		fieldRef = UseSliderCaptureModuleResult.focusTargetRef
	}
end
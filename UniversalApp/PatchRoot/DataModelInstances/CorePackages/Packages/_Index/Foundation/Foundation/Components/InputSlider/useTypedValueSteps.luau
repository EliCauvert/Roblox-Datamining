-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local CalculateAdjacentStepValueModule = require(Foundation.Components.InternalSlider.calculateAdjacentStepValue)
local FormatInputSliderValueModule = require(script.Parent.formatInputSliderValue)
local ServicesModule = require(Foundation.Utility.Wrappers.Services)
local OnChangeCallbackReasonModule = require(Foundation.Enums.OnChangeCallbackReason)
local SliderStepDirectionModule = require(Foundation.Components.InternalSlider.SliderStepDirection)

local function parseTypedValue(p1) --[[ Line: 29 | Recovered 1 call inlined by the compiler ]]
	local Number: number? = tonumber(p1)
	
	return if Number == Number then Number else nil
end

local function getArrowKeyDirection(KeyCode) --[[ Line: 38 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SliderStepDirectionModule (copy)
	return if KeyCode == Enum.KeyCode.Up then SliderStepDirectionModule.Increment elseif KeyCode == Enum.KeyCode.Down then SliderStepDirectionModule.Decrement else nil
end

return function(p1)
	-- upvalues: ReactModule (copy), FormatInputSliderValueModule (copy), CalculateAdjacentStepValueModule (copy), SliderStepDirectionModule (copy), OnChangeCallbackReasonModule (copy), ServicesModule (copy), parseTypedValue (copy), getArrowKeyDirection (copy)
	local UseResult = ReactModule.useCallback(function(p2, Increment)
		-- upvalues: p1 (copy), FormatInputSliderValueModule (upval), CalculateAdjacentStepValueModule (upval), SliderStepDirectionModule (upval), OnChangeCallbackReasonModule (upval), parseTypedValue (upval)
		local Value = p1.getValue()
		local ParseTypedValueResult = nil
		
		if p2.Text ~= FormatInputSliderValueModule(Value) then
			ParseTypedValueResult = parseTypedValue(p2.Text)
		else
			ParseTypedValueResult = nil
		end
		local ClampedParseTypedValueResult = if ParseTypedValueResult then math.clamp(ParseTypedValueResult, p1.range.Min, p1.range.Max) else Value
		local AdjacentStepValueModule = if p1.step then CalculateAdjacentStepValueModule(ClampedParseTypedValueResult, Increment, p1.range, p1.step) else math.clamp(ClampedParseTypedValueResult + (if Increment == SliderStepDirectionModule.Increment then p1.defaultStep else -p1.defaultStep), p1.range.Min, p1.range.Max)
		local FormatInputSliderValueModuleResult = FormatInputSliderValueModule(AdjacentStepValueModule)
		p2.Text = FormatInputSliderValueModuleResult
		p2.CursorPosition = utf8.len(FormatInputSliderValueModuleResult) + 1
		p2.SelectionStart = -1
		p1.changeValue(AdjacentStepValueModule, OnChangeCallbackReasonModule.Keyboard)
	end, {
		p1.getValue,
		p1.changeValue,
		p1.range,
		p1.step,
		p1.defaultStep
	})
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), ServicesModule (upval), SliderStepDirectionModule (upval), UseResult (copy), getArrowKeyDirection (upval)
		if not p1.isTyping or p1.isDisabled then return end
		local InputBeganConnection = ServicesModule.UserInputService.InputBegan:Connect(function(Input)
			-- upvalues: SliderStepDirectionModule (upval), p1 (upval), UseResult (upval), getArrowKeyDirection (upval)
			local KeyCode = Input.KeyCode
			local ArrowKeyDirection = getArrowKeyDirection(KeyCode)
			local Current = p1.textBoxRef.current
			
			if ArrowKeyDirection ~= nil and Current ~= nil and Current:IsFocused() then
				UseResult(Current, ArrowKeyDirection)
			end
		end)
		
		return function()
			-- upvalues: InputBeganConnection (copy)
			InputBeganConnection:Disconnect()
		end
	end, { p1.isTyping, p1.isDisabled, p1.textBoxRef, UseResult })
end
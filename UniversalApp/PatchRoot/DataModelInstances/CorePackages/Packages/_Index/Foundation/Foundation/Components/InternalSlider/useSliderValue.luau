local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Types)
local UseBindableModule = require(Foundation.Utility.useBindable)
local SliderTypeModule = require(Foundation.Enums.SliderType)
local _ = require(script.Parent.useSliderThumbs)

return function(p1, p2, p3)
	-- upvalues: ReactCompilerRuntimeModule (copy), SliderTypeModule (copy), UseBindableModule (copy), ReactModule (copy)
	local IsTypeMatch = nil
	local SingleValue = nil
	local UseBindableModuleResult1 = nil
	local CResult = ReactCompilerRuntimeModule.c(4)
	IsTypeMatch = p1.type == SliderTypeModule.Range
	local UseBindableModuleResult = UseBindableModule(if p1.type == SliderTypeModule.Range then 0 else p1.value)
	SingleValue = UseBindableModuleResult
	UseBindableModuleResult1 = UseBindableModule(if p1.type == SliderTypeModule.Range then p1.value else NumberRange.new(0))
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: IsTypeMatch (ref), UseBindableModuleResult1 (ref), p3 (copy), SingleValue (ref), p2 (copy)
		return if IsTypeMatch then {
			{
				value = UseBindableModuleResult1:map(function(p4)
					return p4.Min
				end),
				testId = `{p3}--min`
			},
			{
				value = UseBindableModuleResult1:map(function(p4)
					return p4.Max
				end),
				testId = `{p3}--max`
			}
		} else {
			{
				value = SingleValue:map(function(Value: number): number
					-- upvalues: p2 (upval)
					return (math.clamp(Value, p2.Min, p2.Max))
				end),
				testId = `{p3}--thumb`
			}
		}
	end, {
		IsTypeMatch, UseBindableModuleResult1, SingleValue, p2.Min, p2.Max, p3
	})
	local UseResult = ReactModule.useCallback(function(p4, MinValue)
		-- upvalues: p1 (copy), SliderTypeModule (upval), UseBindableModuleResult1 (ref)
		if p1.type == SliderTypeModule.Range then
			if p1.onValueChanged then
				local Value = UseBindableModuleResult1:getValue()
				p1.onValueChanged(if p4 == 1 then NumberRange.new(MinValue, Value.Max) else NumberRange.new(Value.Min, MinValue))
				
				return
			end
		elseif p1.onValueChanged then
			p1.onValueChanged(MinValue)
		end
	end, { p1.type, p1.onValueChanged, UseBindableModuleResult1 })
	local CResultEntry = CResult[4]
	
	if CResult[1] ~= UseBindableModuleResult or CResult[2] ~= UseMemoResult or CResult[3] ~= UseResult then
		CResultEntry = {
			thumbs = UseMemoResult,
			onValueChanged = UseResult,
			singleValue = SingleValue
		}
		CResult[1] = UseBindableModuleResult
		CResult[2] = UseMemoResult
		CResult[3] = UseResult
		CResult[4] = CResultEntry
	end
	return CResultEntry
end
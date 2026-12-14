local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local ReactOtterModule = require(Parent.ReactOtter)
local _ = require(Foundation.Components.Types)
local MapBindableModule = require(Foundation.Utility.mapBindable)
local UsePreferencesModule = require(Foundation.Providers.Preferences.usePreferences)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

local function _(Value: number, p1): number
	local MaxDelta = p1.Max - p1.Min
	
	return if MaxDelta <= 0 then 1 else (math.clamp(Value, p1.Min, p1.Max) - p1.Min) / MaxDelta
end

local function getGradientOffset(p1: number): Vector2
	return if p1 <= 0 then Vector2.new(-1, 0) elseif p1 >= 1 then Vector2.new(1, 0) else Vector2.new(p1 - 0.5, 0)
end

local list = {
	function(Value: number, p1): number
		local MaxDelta = p1.Max - p1.Min
		
		return if MaxDelta <= 0 then 1 else (math.clamp(Value, p1.Min, p1.Max) - p1.Min) / MaxDelta
	end
}

return function(p1, p2, p3, p4, p5)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), UsePreferencesModule (copy), ReactIsModule (copy), list (copy), ReactOtterModule (copy), ReactModule (copy), MapBindableModule (copy), getGradientOffset (copy)
	local UseTokensModuleResult = nil
	local UsePreferencesModuleResult = nil
	local IsBinding = nil
	local v1 = nil
	local UseAnimatedBindingResult = nil
	local UseAnimatedBindingResult2 = nil
	local CResult = ReactCompilerRuntimeModule.c(4)
	UseTokensModuleResult = UseTokensModule()
	UsePreferencesModuleResult = UsePreferencesModule()
	IsBinding = ReactIsModule.isBinding(p1)
	v1 = if IsBinding then nil else p1
	UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(list[1](v1 or 0, p2))
	ReactModule.useEffect(function()
		-- upvalues: v1 (ref), p2 (copy), p5 (copy), UsePreferencesModuleResult (ref), UseAnimatedBindingResult2 (ref), ReactOtterModule (upval), UseTokensModuleResult (ref)
		if v1 == nil then return end
		local Value: number = v1
		local MaxDelta = p2.Max - p2.Min
		local ClampedValueRatio = if MaxDelta <= 0 then 1 else (math.clamp(Value, p2.Min, p2.Max) - p2.Min) / MaxDelta
		
		if p5.current and not UsePreferencesModuleResult.reducedMotion then
			UseAnimatedBindingResult2(ReactOtterModule.ease(ClampedValueRatio, {
				easingStyle = UseTokensModuleResult.Ease.StandardOut,
				duration = UseTokensModuleResult.Time.Time_300
			}))
		else
			UseAnimatedBindingResult2((ReactOtterModule.instant(ClampedValueRatio)))
		end
		p5.current = false
	end, {
		v1,
		p2,
		UsePreferencesModuleResult.reducedMotion,
		UseTokensModuleResult
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: IsBinding (ref), MapBindableModule (upval), p1 (copy), p2 (copy), UseAnimatedBindingResult (ref), getGradientOffset (upval)
		return MapBindableModule(if IsBinding then MapBindableModule(p1, function(Value: number): number
			-- upvalues: p2 (upval)
			local MaxDelta = p2.Max - p2.Min
			
			return if MaxDelta <= 0 then 1 else (math.clamp(Value, p2.Min, p2.Max) - p2.Min) / MaxDelta
		end) else UseAnimatedBindingResult, getGradientOffset)
	end, { IsBinding, p1, p2, UseAnimatedBindingResult })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p3 (copy), p4 (copy)
		return {
			color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, p3.Color3),
				ColorSequenceKeypoint.new(0.499, p3.Color3),
				ColorSequenceKeypoint.new(0.5, p4.Color3),
				ColorSequenceKeypoint.new(1, p4.Color3)
			}),
			transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, p3.Transparency or 0),
				NumberSequenceKeypoint.new(0.499, p3.Transparency or 0),
				NumberSequenceKeypoint.new(0.5, p4.Transparency or 0),
				NumberSequenceKeypoint.new(1, p4.Transparency or 0)
			})
		}
	end, { p3, p4 })
	local CResultEntry = CResult[4]
	
	if CResult[1] ~= UseMemoResult or CResult[2] ~= UseMemoResult1.color or CResult[3] ~= UseMemoResult1.transparency then
		CResultEntry = {
			color = UseMemoResult1.color,
			transparency = UseMemoResult1.transparency,
			offset = UseMemoResult
		}
		local Transparency = UseMemoResult1.transparency
		CResult[1] = UseMemoResult
		CResult[2] = UseMemoResult1.color
		CResult[3] = Transparency
		CResult[4] = CResultEntry
	end
	return CResultEntry
end
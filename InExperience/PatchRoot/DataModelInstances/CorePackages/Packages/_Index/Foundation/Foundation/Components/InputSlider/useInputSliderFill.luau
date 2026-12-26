-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local ReactOtterModule = require(Parent.ReactOtter)
local _ = require(Foundation.Components.Types)
local MapBindableModule = require(Foundation.Utility.mapBindable)
local UsePreferencesModule = require(Foundation.Providers.Preferences.usePreferences)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

local function getFraction(Value: number, p1): number --[[ Line: 22 | Recovered 3 calls inlined by the compiler ]]
	local MaxDelta = p1.Max - p1.Min
	
	return if MaxDelta <= 0 then 1 else (math.clamp(Value, p1.Min, p1.Max) - p1.Min) / MaxDelta
end

local function getGradientOffset(A: number): Vector2
	if A <= 0 then
		return Vector2.new(-1, 0)
	elseif A >= 1 then
		return Vector2.new(1, 0)
	else
		return Vector2.new(A - 0.5, 0)
	end
end

return function(p1, p2, p3, p4, p5)
	-- upvalues: UseTokensModule (copy), UsePreferencesModule (copy), ReactIsModule (copy), ReactOtterModule (copy), ReactModule (copy), MapBindableModule (copy), getGradientOffset (copy), getFraction (copy)
	local UseTokensModuleResult = UseTokensModule()
	local UsePreferencesModuleResult = UsePreferencesModule()
	local IsBinding = ReactIsModule.isBinding(p1)
	local v1 = if IsBinding then nil else p1
	local v2 = v1 or 0
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(getFraction(v2, p2))
	ReactModule.useEffect(function()
		-- upvalues: v1 (copy), p2 (copy), p5 (copy), UsePreferencesModuleResult (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), UseTokensModuleResult (copy), getFraction (upval)
		if v1 == nil then return end
		local Fraction = getFraction(v1, p2)
		
		if p5.current and not UsePreferencesModuleResult.reducedMotion then
			UseAnimatedBindingResult2(ReactOtterModule.ease(Fraction, {
				easingStyle = UseTokensModuleResult.Ease.StandardOut,
				duration = UseTokensModuleResult.Time.Time_300
			}))
		else
			UseAnimatedBindingResult2((ReactOtterModule.instant(Fraction)))
		end
		p5.current = false
	end, {
		v1,
		p2,
		UsePreferencesModuleResult.reducedMotion,
		UseTokensModuleResult
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: IsBinding (copy), MapBindableModule (upval), p1 (copy), p2 (copy), UseAnimatedBindingResult (copy), getGradientOffset (upval), getFraction (upval)
		return MapBindableModule(if IsBinding then MapBindableModule(p1, function(A: number): number
			-- upvalues: p2 (upval), getFraction (upval)
			return getFraction(A, p2)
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
	
	return {
		color = UseMemoResult1.color,
		transparency = UseMemoResult1.transparency,
		offset = UseMemoResult
	}
end
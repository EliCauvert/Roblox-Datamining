-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Radius = FoundationModule.Enums.Radius
local UsePulseBindingFunction = FoundationModule.Hooks.usePulseBinding
local UseTokensFunction = FoundationModule.Hooks.useTokens
local WithCommonPropsFunction = FoundationModule.Utility.withCommonProps
local WithDefaultsFunction = FoundationModule.Utility.withDefaults

local function lerp(Transparency, TransparencyDelta, A: number) --[[ Line: 28 | Recovered 1 call inlined by the compiler ]]
	return (1 - A) * Transparency + TransparencyDelta * A
end

local Data = {
	testId = "--foundation-skeleton",
	radius = Radius.None,
	Size = UDim2.fromScale(1, 1)
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsFunction (copy), Data (copy), UsePulseBindingFunction (copy), UseTokensFunction (copy), Radius (copy), ReactModule (copy), View (copy), WithCommonPropsFunction (copy), lerp (copy)
	local WithDefaultsResult = WithDefaultsFunction(p1, Data)
	local UsePulseBindingResult = UsePulseBindingFunction(2)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(View, WithCommonPropsFunction(WithDefaultsResult, {
		cornerRadius = if WithDefaultsResult.radius == Radius.None then nil else UDim.new(0, UseTokensResult.Radius[WithDefaultsResult.radius]),
		backgroundStyle = UsePulseBindingResult:map(function(A: number)
			-- upvalues: UseTokensResult (copy), lerp (upval)
			return {
				Color3 = UseTokensResult.Color.Shift.Shift_300.Color3,
				Transparency = lerp(UseTokensResult.Color.Extended.White.White_10.Transparency, UseTokensResult.Color.Extended.White.White_10.Transparency - 0.1, A)
			}
		end),
		Size = WithDefaultsResult.Size,
		ref = Ref
	}))
end))
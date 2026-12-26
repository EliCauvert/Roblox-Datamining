-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local UseClockFunction = require(Parent.ReactUtils).useClock
local Components = Foundation.Components
local _ = require(Components.Types)
local ViewModule = require(Components.View)
local RadiusModule = require(Foundation.Enums.Radius)
local UsePreferencesModule = require(Foundation.Providers.Preferences.usePreferences)
local UsePulseBindingModule = require(Foundation.Utility.usePulseBinding)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local LerpModule = require(Foundation.Utility.lerp)
local Data = {
	testId = "--foundation-skeleton",
	radius = RadiusModule.None,
	Size = UDim2.fromScale(1, 1)
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseClockFunction (copy), UsePulseBindingModule (copy), UseTokensModule (copy), UsePreferencesModule (copy), RadiusModule (copy), ReactModule (copy), ViewModule (copy), WithCommonPropsModule (copy), LerpModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseClockResult = UseClockFunction()
	local UsePulseBindingModuleResult = UsePulseBindingModule(2)
	local UseTokensModuleResult = UseTokensModule()
	local UsePreferencesModuleResult = UsePreferencesModule()
	local Shimmer = UseTokensModuleResult.Color.Common.Shimmer
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		cornerRadius = if WithDefaultsModuleResult.radius == RadiusModule.None then nil else UDim.new(0, UseTokensModuleResult.Radius[WithDefaultsModuleResult.radius]),
		backgroundStyle = if UsePreferencesModuleResult.reducedMotion then UsePulseBindingModuleResult:map(function(p2)
			-- upvalues: Shimmer (copy), LerpModule (upval)
			local Transparency: number = Shimmer.Transparency
			
			return {
				Color3 = Shimmer.Color3,
				Transparency = LerpModule(Transparency, Transparency - 0.1, p2)
			}
		end) else UseTokensModuleResult.Color.Extended.White.White_100,
		Size = WithDefaultsModuleResult.Size,
		ref = Ref
	}), {
		Gradient = if UsePreferencesModuleResult.reducedMotion then nil else ReactModule.createElement("UIGradient", {
			Rotation = 15,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Shimmer.Color3),
				ColorSequenceKeypoint.new(0.5, UseTokensModuleResult.Color.Extended.White.White_30.Color3),
				ColorSequenceKeypoint.new(1, Shimmer.Color3)
			}),
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, Shimmer.Transparency),
				NumberSequenceKeypoint.new(0.5, UseTokensModuleResult.Color.Extended.White.White_30.Transparency),
				NumberSequenceKeypoint.new(1, Shimmer.Transparency)
			}),
			Offset = UseClockResult:map(function(Scale: number): Vector2
				return Vector2.new(Scale * 2 % 3 - 1.5, 0)
			end)
		})
	})
end))
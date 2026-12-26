-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local MomentsCommonModule = require(Parent.MomentsCommon)
local View = FoundationModule.View
local Enums = FoundationModule.Enums
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local Config = { dampingRatio = 0.9, frequency = 6 }

return function(p1)
	-- upvalues: FoundationModule (copy), UsePreferencesFunction (copy), MomentsCommonModule (copy), ReactOtterModule (copy), ReactModule (copy), Config (copy), View (copy), Enums (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local ReducedMotion = UsePreferencesFunction().reducedMotion
	local UseScreenSizeResult = MomentsCommonModule.Hooks.useScreenSize()
	local Size600 = UseTokensResult.Size.Size_600
	local Size600_1 = UseTokensResult.Size.Size_600
	local Size900 = UseTokensResult.Size.Size_900
	local ClampedX = math.clamp(UseScreenSizeResult.X * 0.625, math.min(712, (math.max(0, UseScreenSizeResult.X - UseTokensResult.Size.Size_1200))), 1500)
	local NewSize = UseTokensResult.Size.Size_200 + UseTokensResult.Size.Size_600
	local Largest = math.max(72, UseScreenSizeResult.Y - Size600 - Size600_1)
	local NewNewSize = (p1.contentHeight or 0) + NewSize
	local Largest1: number = if p1.fillAvailable then Largest else math.clamp(math.max(NewNewSize, 72), 72, Largest)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(72)
	ReactModule.useEffect(function()
		-- upvalues: ReducedMotion (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Largest1 (copy), Config (upval)
		if ReducedMotion then
			UseAnimatedBindingResult2(ReactOtterModule.instant(Largest1))
		else
			UseAnimatedBindingResult2(ReactOtterModule.spring(Largest1, Config))
		end
	end, { Largest1, ReducedMotion, UseAnimatedBindingResult2 })
	local UseAnimatedBindingResult1, UseAnimatedBindingResult2_1 = ReactOtterModule.useAnimatedBinding(0)
	ReactModule.useEffect(function()
		-- upvalues: ReducedMotion (copy), UseAnimatedBindingResult2_1 (copy), ReactOtterModule (upval), Config (upval)
		if ReducedMotion then
			UseAnimatedBindingResult2_1(ReactOtterModule.instant(1))
		else
			UseAnimatedBindingResult2_1(ReactOtterModule.spring(1, Config))
		end
	end, { ReducedMotion, UseAnimatedBindingResult2_1 })
	
	return ReactModule.createElement(View, {
		tag = "size-full",
		testId = "--moments-search-desktop-popover"
	}, {
		Scrim = ReactModule.createElement(View, {
			tag = "size-full",
			ZIndex = 1,
			testId = "--moments-search-desktop-scrim",
			backgroundStyle = UseAnimatedBindingResult1:map(function(Scale)
				-- upvalues: UseTokensResult (copy)
				local Scrim = UseTokensResult.Color.Common.Scrim
				
				return {
					Color3 = Scrim.Color3,
					Transparency = 1 - (1 - Scrim.Transparency) * Scale
				}
			end),
			onActivated = p1.onDismiss,
			stateLayer = { affordance = Enums.StateLayerAffordance.None }
		}),
		Panel = ReactModule.createElement(View, {
			ZIndex = 2,
			testId = "--moments-search-desktop-panel",
			Position = UDim2.new(0.5, 0, 0, Size600),
			Size = UseAnimatedBindingResult:map(function(YOffset): UDim2
				-- upvalues: ClampedX (copy)
				return UDim2.fromOffset(ClampedX, YOffset)
			end),
			padding = {
				top = UDim.new(0, UseTokensResult.Size.Size_200),
				left = UDim.new(0, Size900),
				right = UDim.new(0, Size900),
				bottom = UDim.new(0, UseTokensResult.Size.Size_600)
			},
			tag = {
				["shadow-raised-100"] = true,
				["anchor-top-center"] = true,
				["radius-large"] = true,
				clip = true,
				["bg-surface-0"] = true
			}
		}, {
			ClickSink = ReactModule.createElement(View, {
				tag = "size-full",
				ZIndex = 0,
				onActivated = function() end,
				stateLayer = { affordance = Enums.StateLayerAffordance.None }
			}),
			Body = ReactModule.createElement(View, { tag = "size-full col", ZIndex = 1 }, p1.children)
		})
	})
end
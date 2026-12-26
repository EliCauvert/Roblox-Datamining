-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local ReactModule = require(Parent.React)
local TutilsModule = require(Parent.tutils)
local FoundationModule = require(Parent.Foundation)
local ReactOtterModule = require(Parent.ReactOtter)
local FFlagAXMISWithBlackbird = require(Parent.SharedFlags).FFlagAXMISWithBlackbird
local AXBuyDelayMillisecondsRatio = game:DefineFastInt("AXBuyDelayMilliseconds", 1000) / 1000

return ReactModule.memo(function(Frame)
	-- upvalues: FoundationModule (copy), ReactModule (copy), ReactOtterModule (copy), AXBuyDelayMillisecondsRatio (copy), FFlagAXMISWithBlackbird (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(true)
	end, { UseStateResult })
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(1, UseResult)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), AXBuyDelayMillisecondsRatio (upval)
		if not UseStateResult then
			UseAnimatedBindingResult2(ReactOtterModule.ease(0, {
				duration = AXBuyDelayMillisecondsRatio,
				easingStyle = Enum.EasingStyle.Linear
			}))
		end
	end, { UseStateResult })
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y fill",
		LayoutOrder = if FFlagAXMISWithBlackbird then Frame.LayoutOrder else nil
	}, {
		BuyButton = ReactModule.createElement(FoundationModule.Button, {
			testId = "CheckoutBuyButton_BuyButton",
			text = Frame.label,
			onActivated = Frame.onCheckoutButtonActivated,
			variant = FoundationModule.Enums.ButtonVariant.Emphasis,
			size = FoundationModule.Enums.ButtonSize.Medium,
			fillBehavior = FoundationModule.Enums.FillBehavior.Fill,
			isDisabled = not UseStateResult or Frame.isPurchasing,
			isLoading = Frame.isPurchasing
		}),
		CooldownBar = ReactModule.createElement(FoundationModule.View, {
			isDisabled = true,
			backgroundStyle = {
				Transparency = 0.5,
				Color3 = UseTokensResult.Color.Surface.Surface_0.Color3
			},
			Position = UDim2.fromScale(1, 0),
			Size = UseAnimatedBindingResult:map(function(p1): UDim2
				return UDim2.fromScale(-p1, 1)
			end)
		})
	})
end, TutilsModule.deepEqual)
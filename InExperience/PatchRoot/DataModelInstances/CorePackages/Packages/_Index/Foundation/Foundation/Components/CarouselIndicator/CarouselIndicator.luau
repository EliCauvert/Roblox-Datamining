-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.1ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.Otter)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local UseRefCacheFunction = require(Parent.ReactUtils).useRefCache
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local DotModule = require(script.Parent.Dot)
local GetCarouselIndicatorDotsConfigModule = require(script.Parent.getCarouselIndicatorDotsConfig)

local function getDotCenter(Dots, ActiveVisibleIndex, Size): number
	local ScaledLargest = math.max(#Dots - 1, 0) * Size
	local NewSize = 0
	
	for i, Dot in Dots do
		ScaledLargest += Dot.size
		
		if i < ActiveVisibleIndex then
			NewSize += Dot.size + Size
		elseif i == ActiveVisibleIndex then
			NewSize += Dot.size / 2
		end
	end
	return NewSize - ScaledLargest / 2
end

local Config = {
	page = 1,
	count = 5,
	testId = "--foundation-carousel-indicator"
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: WithDefaultsModule (copy), Config (copy), UseTokensModule (copy), ReactModule (copy), GetCarouselIndicatorDotsConfigModule (copy), ReactOtterModule (copy), UseRefCacheFunction (copy), getDotCenter (copy), DotModule (copy), ViewModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Config)
	local UseTokensModuleResult = UseTokensModule()
	local Count: number = WithDefaultsModuleResult.count
	local Size100 = UseTokensModuleResult.Size.Size_100
	local Size200 = UseTokensModuleResult.Size.Size_200
	local Size100_1 = UseTokensModuleResult.Size.Size_100
	local Smallest = math.min(5, Count)
	local XOffset = Smallest * Size200 + (Smallest - 1) * Size100
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetCarouselIndicatorDotsConfigModule (upval), Size200 (copy), Size100_1 (copy), WithDefaultsModuleResult (copy), Count (copy)
		return GetCarouselIndicatorDotsConfigModule(Size200, Size100_1, WithDefaultsModuleResult.page, Count)
	end, { Size200, Size100_1, WithDefaultsModuleResult.page, Count })
	local UseRefResult = ReactModule.useRef(nil)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0)
	local UseRefCacheResult = UseRefCacheFunction()
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseTokensModuleResult (copy)
		return {
			easingStyle = UseTokensModuleResult.Ease.StandardOut,
			duration = UseTokensModuleResult.Time.Time_200
		}
	end, { UseTokensModuleResult })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseMemoResult (copy), getDotCenter (upval), Size100 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), UseMemoResult1 (copy), UseAnimatedBindingResult (copy)
		local Current = UseRefResult.current
		UseRefResult.current = UseMemoResult
		
		if Current and Current.count == UseMemoResult.count and Current.page ~= UseMemoResult.page then
			local DotCenterDelta = getDotCenter(Current.dots, math.clamp(Current.activeVisibleIndex + (UseMemoResult.page - Current.page), 1, #Current.dots), Size100) - getDotCenter(UseMemoResult.dots, UseMemoResult.activeVisibleIndex, Size100)
			UseAnimatedBindingResult2(ReactOtterModule.ease(0, {
				easingStyle = UseMemoResult1.easingStyle,
				duration = UseMemoResult1.duration,
				startingValue = UseAnimatedBindingResult:getValue() + DotCenterDelta
			}))
		else
			UseAnimatedBindingResult2((ReactOtterModule.instant(0)))
		end
	end, { UseMemoResult, Size100, UseMemoResult1 })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseTokensModuleResult (copy)
		return {
			easingStyle = UseTokensModuleResult.Ease.Linear,
			duration = UseTokensModuleResult.Time.Time_100
		}
	end, { UseTokensModuleResult })
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: UseTokensModuleResult (copy)
		return {
			easingStyle = UseTokensModuleResult.Ease.StandardOut,
			duration = UseTokensModuleResult.Time.Time_300
		}
	end, { UseTokensModuleResult })
	ReactModule.useImperativeHandle(p2, function()
		-- upvalues: WithDefaultsModuleResult (copy), UseMemoResult (copy), UseRefCacheResult (copy)
		if not WithDefaultsModuleResult.onActivated then
			return nil
		end
		local Page = nil
		
		for _, Dot in UseMemoResult.dots do
			if not Dot.isActive then
				Page = Dot.page
				break
			end
		end
		return if Page then UseRefCacheResult[Page].current else nil
	end, {
		UseRefCacheResult,
		UseMemoResult.dots,
		WithDefaultsModuleResult.onActivated
	})
	local Elements = {}
	
	for LayoutOrder, Dot in UseMemoResult.dots do
		local Dot1 = UseMemoResult.dots[LayoutOrder - 1]
		local Dot11 = UseMemoResult.dots[LayoutOrder + 1]
		local Dot2 = if Dot1 and Dot1.isActive then UseMemoResult.dots[LayoutOrder - 2] else Dot1
		local Dot3 = if Dot11 and Dot11.isActive then UseMemoResult.dots[LayoutOrder + 2] else Dot11
		Elements[`Page{Dot.page}`] = ReactModule.createElement(DotModule, {
			LayoutOrder = LayoutOrder,
			scale = Dot.size / Size200,
			isActive = Dot.isActive,
			maxSize = Size200,
			page = Dot.page,
			scaleEaseConfig = UseMemoResult3,
			colorEaseConfig = UseMemoResult2,
			onActivated = if Dot.isActive then nil else WithDefaultsModuleResult.onActivated,
			Selectable = not Dot.isActive and WithDefaultsModuleResult.onActivated ~= nil,
			NextSelectionUp = WithDefaultsModuleResult.NextSelectionUp,
			NextSelectionDown = WithDefaultsModuleResult.NextSelectionDown,
			NextSelectionLeft = if Dot2 == nil then WithDefaultsModuleResult.NextSelectionLeft else UseRefCacheResult[Dot2.page],
			NextSelectionRight = if Dot3 == nil then WithDefaultsModuleResult.NextSelectionRight else UseRefCacheResult[Dot3.page],
			ref = UseRefCacheResult[Dot.page],
			testId = `{WithDefaultsModuleResult.testId}--page-{Dot.page}`
		})
	end
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: Size100 (copy)
		return {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, Size100),
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			HorizontalAlignment = Enum.HorizontalAlignment.Center
		}
	end, { Size100 })
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, { tag = "auto-xy" }), {
		Dots = ReactModule.createElement(ViewModule, {
			tag = "auto-y",
			Size = UDim2.fromOffset(XOffset, 0),
			layout = UseMemoResult4,
			Position = UseAnimatedBindingResult:map(function(XOffset): UDim2
				return UDim2.fromOffset(XOffset, 0)
			end),
			testId = `{WithDefaultsModuleResult.testId}--dots`
		}, Elements)
	})
end))
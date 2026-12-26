-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local _ = require(Parent.Style)
local _ = require(Parent.Foundation)
local ResponsiveModule = require(Parent.Responsive)
local HasExtraPlatformInsetFunction = ResponsiveModule.HardwareSafeAreaInsets.hasExtraPlatformInset
local ArgCheckModule = require(Parent.ArgCheck)
local CalculateNumColumnsModule = require(CollectionViews.calculateNumColumns)
local CollectionItemSize = require(CollectionViews.CollectionViewTypes).CollectionItemSize
local XSmallCollectionItemMinItemCount = game:DefineFastInt("XSmallCollectionItemMinItemCount", 3)
local XSmallCollectionItemMaxItemCount = game:DefineFastInt("XSmallCollectionItemMaxItemCount", 20)
local XSmallCollectionItemMinItemWidth = game:DefineFastInt("XSmallCollectionItemMinItemWidth", 100)
local XSmallCollectionItemVerticalGap = game:DefineFastInt("XSmallCollectionItemVerticalGap", 16)
local SmallCollectionItemMinItemCount = game:DefineFastInt("SmallCollectionItemMinItemCount", 3)
local SmallCollectionItemMaxItemCount = game:DefineFastInt("SmallCollectionItemMaxItemCount", 12)
local SmallCollectionItemMinItemWidth = game:DefineFastInt("SmallCollectionItemMinItemWidth", 150)
local SmallCollectionItemVerticalGap = game:DefineFastInt("SmallCollectionItemVerticalGap", 16)
local MediumCollectionItemMinItemCount = game:DefineFastInt("MediumCollectionItemMinItemCount", 2)
local MediumCollectionItemMaxItemCount = game:DefineFastInt("MediumCollectionItemMaxItemCount", 6)
local MediumCollectionItemMinItemWidth = game:DefineFastInt("MediumCollectionItemMinItemWidth", 233)
local MediumCollectionItemVerticalGap = game:DefineFastInt("MediumCollectionItemVerticalGap", 16)
local LargeCollectionItemMinItemCount = game:DefineFastInt("LargeCollectionItemMinItemCount", 1)
local LargeCollectionItemMaxItemCount = game:DefineFastInt("LargeCollectionItemMaxItemCount", 4)
local LargeCollectionItemMinItemWidth = game:DefineFastInt("LargeCollectionItemMinItemWidth", 300)
local LargeCollectionItemVerticalGap = game:DefineFastInt("LargeCollectionItemVerticalGap", 16)
local XLargeCollectionItemMinItemCount = game:DefineFastInt("XLargeCollectionItemMinItemCount", 1)
local XLargeCollectionItemMaxItemCount = game:DefineFastInt("XLargeCollectionItemMaxItemCount", 1)
local XLargeCollectionItemMinItemWidth = game:DefineFastInt("XLargeCollectionItemMinItemWidth", 300)
local XLargeCollectionItemVerticalGap = game:DefineFastInt("XLargeCollectionItemVerticalGap", 16)
local XLargeCollectionItemFractionalPercentRatio = game:DefineFastInt("XLargeCollectionItemFractionalPercent", 10) / 100
local LargeCollectionItemFractionalPercentRatio = game:DefineFastInt("LargeCollectionItemFractionalPercent", 30) / 100
local MediumCollectionItemFractionalPercentRatio = game:DefineFastInt("MediumCollectionItemFractionalPercent", 15) / 100
local SmallCollectionItemFractionalPercentRatio = game:DefineFastInt("SmallCollectionItemFractionalPercent", 15) / 100
local XSmallCollectionItemFractionalPercentRatio = game:DefineFastInt("XSmallCollectionItemFractionalPercent", 15) / 100
local FFlagLuaAppLayoutParamsInContext = require(Parent.SharedFlags).FFlagLuaAppLayoutParamsInContext

local function scaleSizeForPlatform(LargeCollectionItemMinItemWidth, p1) --[[ Line: 58 | Recovered 18 calls inlined by the compiler ]]
	-- upvalues: FFlagLuaAppLayoutParamsInContext (copy)
	return LargeCollectionItemMinItemWidth * (if FFlagLuaAppLayoutParamsInContext then p1.Config.UI.Scale else p1.Stroke.Standard)
end

local function getLegacySideMargin(p1, p2)
	-- upvalues: FFlagLuaAppLayoutParamsInContext (copy), scaleSizeForPlatform (copy)
	return if p1 < scaleSizeForPlatform(1024, p2) then if FFlagLuaAppLayoutParamsInContext then p2.Padding.Medium else p2.Size.Size_300 elseif p1 < scaleSizeForPlatform(1280, p2) then scaleSizeForPlatform(18, p2) elseif p1 < scaleSizeForPlatform(1440, p2) then if FFlagLuaAppLayoutParamsInContext then p2.Margin.Medium else p2.Size.Size_600 elseif p1 < scaleSizeForPlatform(1920, p2) then scaleSizeForPlatform(34, p2) elseif p1 < scaleSizeForPlatform(2260, p2) then scaleSizeForPlatform(38, p2) elseif FFlagLuaAppLayoutParamsInContext then p2.Margin.Large else p2.Size.Size_1200
end

local function getLegacyColumnGap(p1: number, p2) --[[ Line: 92 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagLuaAppLayoutParamsInContext (copy)
	return if p1 < 1024 then if FFlagLuaAppLayoutParamsInContext then p2.Gap.Medium else p2.Size.Size_300 elseif p1 < 1280 then 18 elseif FFlagLuaAppLayoutParamsInContext then p2.Gap.XXLarge else p2.Size.Size_600
end

return {
	calculateNumColumns = function(p1, Scale: number, p2, Small, p3)
		-- upvalues: CollectionItemSize (copy), XLargeCollectionItemMinItemWidth (copy), FFlagLuaAppLayoutParamsInContext (copy), XLargeCollectionItemMinItemCount (copy), XLargeCollectionItemMaxItemCount (copy), LargeCollectionItemMinItemWidth (copy), LargeCollectionItemMinItemCount (copy), LargeCollectionItemMaxItemCount (copy), MediumCollectionItemMinItemWidth (copy), MediumCollectionItemMinItemCount (copy), MediumCollectionItemMaxItemCount (copy), ArgCheckModule (copy), SmallCollectionItemMinItemWidth (copy), SmallCollectionItemMinItemCount (copy), SmallCollectionItemMaxItemCount (copy), XSmallCollectionItemMinItemWidth (copy), XSmallCollectionItemMinItemCount (copy), XSmallCollectionItemMaxItemCount (copy), CalculateNumColumnsModule (copy), scaleSizeForPlatform (copy)
		local ScaleSizeForPlatformResult = nil
		local XLargeCollectionItemMinItemCount1 = nil
		local XLargeCollectionItemMaxItemCount1 = nil
		if Small == CollectionItemSize.XLarge then
			ScaleSizeForPlatformResult = scaleSizeForPlatform(XLargeCollectionItemMinItemWidth, p3)
			XLargeCollectionItemMinItemCount1 = XLargeCollectionItemMinItemCount
			XLargeCollectionItemMaxItemCount1 = XLargeCollectionItemMaxItemCount
		elseif Small == CollectionItemSize.Large then
			ScaleSizeForPlatformResult = scaleSizeForPlatform(LargeCollectionItemMinItemWidth, p3)
			XLargeCollectionItemMinItemCount1 = LargeCollectionItemMinItemCount
			XLargeCollectionItemMaxItemCount1 = LargeCollectionItemMaxItemCount
		elseif Small == CollectionItemSize.Medium then
			ScaleSizeForPlatformResult = scaleSizeForPlatform(MediumCollectionItemMinItemWidth, p3)
			XLargeCollectionItemMinItemCount1 = MediumCollectionItemMinItemCount
			XLargeCollectionItemMaxItemCount1 = MediumCollectionItemMaxItemCount
		elseif Small == CollectionItemSize.Small then
			ArgCheckModule.assert(Small == CollectionItemSize.Small)
			ScaleSizeForPlatformResult = scaleSizeForPlatform(SmallCollectionItemMinItemWidth, p3)
			XLargeCollectionItemMinItemCount1 = SmallCollectionItemMinItemCount
			XLargeCollectionItemMaxItemCount1 = SmallCollectionItemMaxItemCount
		else
			ArgCheckModule.assert(Small == CollectionItemSize.XSmall)
			ScaleSizeForPlatformResult = scaleSizeForPlatform(XSmallCollectionItemMinItemWidth, p3)
			XLargeCollectionItemMinItemCount1 = XSmallCollectionItemMinItemCount
			XLargeCollectionItemMaxItemCount1 = XSmallCollectionItemMaxItemCount
		end
		return CalculateNumColumnsModule(ScaleSizeForPlatformResult, p2, XLargeCollectionItemMinItemCount1, XLargeCollectionItemMaxItemCount1, p1 - Scale * 2)
	end,
	calculateSideMargin = function(_, p1, p2)
		-- upvalues: HasExtraPlatformInsetFunction (copy), FFlagLuaAppLayoutParamsInContext (copy), getLegacySideMargin (copy)
		return if HasExtraPlatformInsetFunction() then if FFlagLuaAppLayoutParamsInContext then p1.Size.Size_1600 else p1.Size.Size_1600 else getLegacySideMargin(p2, p1)
	end,
	calculateColumnGap = function(_, p1, p2: number)
		-- upvalues: FFlagLuaAppLayoutParamsInContext (copy), getLegacyColumnGap (copy)
		return getLegacyColumnGap(p2, p1)
	end,
	calculateVerticalPadding = function(p1, Large)
		-- upvalues: CollectionItemSize (copy), XLargeCollectionItemVerticalGap (copy), FFlagLuaAppLayoutParamsInContext (copy), LargeCollectionItemVerticalGap (copy), MediumCollectionItemVerticalGap (copy), SmallCollectionItemVerticalGap (copy), XSmallCollectionItemVerticalGap (copy), scaleSizeForPlatform (copy)
		return if Large == CollectionItemSize.XLarge then scaleSizeForPlatform(XLargeCollectionItemVerticalGap, p1) elseif Large == CollectionItemSize.Large then scaleSizeForPlatform(LargeCollectionItemVerticalGap, p1) elseif Large == CollectionItemSize.Medium then scaleSizeForPlatform(MediumCollectionItemVerticalGap, p1) elseif Large == CollectionItemSize.Small then scaleSizeForPlatform(SmallCollectionItemVerticalGap, p1) else scaleSizeForPlatform(XSmallCollectionItemVerticalGap, p1)
	end,
	calculateFractionalItemAmount = function(Large, Directional)
		-- upvalues: CollectionItemSize (copy), ResponsiveModule (copy), XLargeCollectionItemFractionalPercentRatio (copy), LargeCollectionItemFractionalPercentRatio (copy), MediumCollectionItemFractionalPercentRatio (copy), SmallCollectionItemFractionalPercentRatio (copy), XSmallCollectionItemFractionalPercentRatio (copy)
		return if Large == CollectionItemSize.XLarge then if Directional == ResponsiveModule.Input.Directional then 0 else XLargeCollectionItemFractionalPercentRatio elseif Large == CollectionItemSize.Large then if Directional == ResponsiveModule.Input.Directional then 0 else LargeCollectionItemFractionalPercentRatio elseif Large == CollectionItemSize.Medium then if Directional == ResponsiveModule.Input.Directional then 0 else MediumCollectionItemFractionalPercentRatio elseif Large == CollectionItemSize.Small then if Directional == ResponsiveModule.Input.Directional then 0 else SmallCollectionItemFractionalPercentRatio elseif Directional == ResponsiveModule.Input.Directional then 0 else XSmallCollectionItemFractionalPercentRatio
	end,
	calculateMaxTilesToShow = function(Directional)
		-- upvalues: ResponsiveModule (copy)
		return if Directional == ResponsiveModule.Input.Directional then 20 else nil
	end,
	calculateLoadMoreThreshold = function(A: number): number
		return (math.max(1000, A))
	end
}
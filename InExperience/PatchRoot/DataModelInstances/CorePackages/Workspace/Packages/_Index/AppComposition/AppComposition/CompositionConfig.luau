-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local AppComposition = script:FindFirstAncestor("AppComposition")
local Parent = AppComposition.Parent
local Breakpoint = require(Parent.Foundation).Enums.Breakpoint
local _ = require(AppComposition.AppCompositionTypes)
local AppCompositionEnumsModule = require(AppComposition.AppCompositionEnums)
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local RegionName = AppCompositionEnumsModule.RegionName

local function getRegionOverrides(SupportRegion) --[[ Line: 24 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: RegionName (copy)
	return if SupportRegion == RegionName.SupportRegion then { widthScale = 0.33, minWidth = 355 } else nil
end

local function getBaseConfig(Large, p1)
	-- upvalues: Breakpoint (copy)
	if Large == Breakpoint.XSmall then
		local Size300: number = p1.Size.Size_300
		
		return {
			columns = 3,
			margin = Size300,
			gutter = p1.Gutter.Small,
			carouselPeek = 2 * Size300
		}
	elseif Large == Breakpoint.Small then
		local Small: number = p1.Margin.Small
		
		return {
			columns = 6,
			margin = Small,
			gutter = p1.Gutter.Medium,
			carouselPeek = 2 * Small
		}
	else
		return if Large == Breakpoint.Medium then {
			columns = 12,
			carouselPeek = 0,
			margin = p1.Size.Size_800,
			gutter = p1.Gutter.Large
		} elseif Large == Breakpoint.Large then {
			columns = 12,
			carouselPeek = 0,
			margin = p1.Size.Size_800,
			gutter = p1.Gutter.Large
		} elseif Large == Breakpoint.XLarge then {
			columns = 12,
			carouselPeek = 0,
			margin = p1.Size.Size_1600,
			gutter = p1.Gutter.XLarge
		} else {
			columns = 12,
			carouselPeek = 0,
			margin = p1.Size.Size_1600,
			gutter = p1.Gutter.XLarge
		}
	end
end

local function resolveLayout(p1, p2) --[[ Line: 89 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: getBaseConfig (copy)
	return (getBaseConfig(p1, p2))
end

local function getRegionLayout(p1, p2, p3)
	-- upvalues: getBaseConfig (copy), RegionName (copy), resolveLayout (copy), getRegionOverrides (copy)
	local ResolveLayoutResult = resolveLayout(p2, p3)
	local RegionOverrides = getRegionOverrides(p1)
	
	if RegionOverrides then
		ResolveLayoutResult.width = RegionOverrides.width
		ResolveLayoutResult.widthScale = RegionOverrides.widthScale
		ResolveLayoutResult.minWidth = RegionOverrides.minWidth
		ResolveLayoutResult.maxWidth = RegionOverrides.maxWidth
	end
	return ResolveLayoutResult
end

return {
	getBaseConfig = getBaseConfig,
	resolveLayout = if FFlagEnableSplitPane then resolveLayout else nil,
	getRegionOverrides = if FFlagEnableSplitPane then getRegionOverrides else nil,
	getRegionLayout = if FFlagEnableSplitPane then getRegionLayout else nil
}
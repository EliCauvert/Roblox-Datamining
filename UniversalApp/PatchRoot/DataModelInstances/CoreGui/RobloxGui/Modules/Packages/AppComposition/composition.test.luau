local Parent = script:FindFirstAncestor("AppComposition").Parent
local BreakpointModule = require(Parent.AppComposition.Breakpoint)
local CompositionTagsModule = require(Parent.AppComposition.CompositionTags)
local LayoutValueSetModule = require(Parent.AppComposition.LayoutValueSet)
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local GetIsCompactBreakpointModule = require(Parent.AppComposition.getIsCompactBreakpoint)
local ResolveCanvasWidthsModule = require(Parent.AppComposition.resolveCanvasWidths)
local SetupCompositionStyleRulesModule = require(Parent.AppComposition.setupCompositionStyleRules)
local LayoutValueSetModule1 = require(script.Parent.LayoutValueSet)
local ValueSetsModule = require(script.Parent.ValueSets)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local SignalsModule = require(Parent.Signals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local config = {
	Size = {
		Size_300 = 12,
		Size_800 = 32,
		Size_900 = 36,
		Size_1000 = 40,
		Size_1200 = 48,
		Size_1500 = 60,
		Size_1600 = 64
	},
	Margin = { Small = 16, Medium = 24 },
	Gutter = { Small = 8, Medium = 12, Large = 16, XLarge = 20 }
}
local config1 = {
	Size = {
		Size_300 = 12,
		Size_800 = 32,
		Size_900 = 36,
		Size_1000 = 40,
		Size_1200 = 48,
		Size_1500 = 60,
		Size_1600 = 64
	},
	Margin = { Small = 20, Medium = 24 },
	Gutter = { Small = 8, Medium = 12, Large = 16, XLarge = 20 }
}
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEach)

local function _(p1)
	-- upvalues: Callback (copy)
	if p1 then
		local _, CallbackResult2 = Callback(nil, nil, p1)
		
		return CallbackResult2
	else
		local _, CallbackResult2_1 = Callback()
		
		return CallbackResult2_1
	end
end

local _ = function(p1, p2, p3)
	-- upvalues: TokenScaleAtPreferenceModule (copy)
	local P3 = p3 or 1
	p1.setViewportSize(Vector2.new(p2 / P3 * TokenScaleAtPreferenceModule(P3), 800))
	p1.setTokenScale(P3)
end

DescribeFunction("the active value set's breakpoints", function()
	-- upvalues: ItFunction (copy), ValueSetsModule (copy), LayoutValueSetModule1 (copy), ExpectFunction (copy), BreakpointModule (copy)
	ItFunction("maps design-space widths to breakpoints at the inclusive thresholds", function()
		-- upvalues: ValueSetsModule (upval), LayoutValueSetModule1 (upval), ExpectFunction (upval), BreakpointModule (upval)
		local ResolveBreakpointFunction = ValueSetsModule.get(LayoutValueSetModule1).resolveBreakpoint
		ExpectFunction({
			ResolveBreakpointFunction(0), ResolveBreakpointFunction(360),
			ResolveBreakpointFunction(361), ResolveBreakpointFunction(600),
			ResolveBreakpointFunction(601), ResolveBreakpointFunction(1140)
		}).toEqual({
			BreakpointModule.XSmall, BreakpointModule.XSmall, BreakpointModule.Small,
			BreakpointModule.Small, BreakpointModule.Medium, BreakpointModule.Medium
		})
		ExpectFunction({
			ResolveBreakpointFunction(1141),
			ResolveBreakpointFunction(1520),
			ResolveBreakpointFunction(1521),
			ResolveBreakpointFunction(1920),
			ResolveBreakpointFunction(1921)
		}).toEqual({
			BreakpointModule.Large,
			BreakpointModule.Large,
			BreakpointModule.XLarge,
			BreakpointModule.XLarge,
			BreakpointModule.XXLarge
		})
	end)
end)
DescribeFunction("CompositionConfig", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), BreakpointModule (copy), config (copy)
	ItFunction("returns the preset per breakpoint from the tokens", function()
		-- upvalues: ExpectFunction (upval), BreakpointModule (upval), config (upval)
		local GetBaseConfigFunction = require(script.Parent.CompositionConfig).getBaseConfig
		ExpectFunction(GetBaseConfigFunction(BreakpointModule.XSmall, config)).toEqual({ margin = 12, gutter = 8, columns = 3, carouselPeek = 24 })
		ExpectFunction(GetBaseConfigFunction(BreakpointModule.Small, config)).toEqual({ margin = 16, gutter = 12, columns = 6, carouselPeek = 32 })
		ExpectFunction(GetBaseConfigFunction(BreakpointModule.Large, config)).toEqual({ margin = 32, gutter = 16, columns = 12, carouselPeek = 0 })
		ExpectFunction(GetBaseConfigFunction(BreakpointModule.XXLarge, config)).toEqual({ margin = 64, gutter = 20, columns = 12, carouselPeek = 0 })
	end)
end)
DescribeFunction("getCompositionLayout", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetCompositionLayoutModule (copy), ExpectFunction (copy), ValueSetsModule (copy), LayoutValueSetModule1 (copy), TokenScaleAtPreferenceModule (copy), BreakpointModule (copy), GetIsCompactBreakpointModule (copy), ResolveCanvasWidthsModule (copy), SignalsModule (copy)
	ItFunction("is one store per runtime host", function()
		-- upvalues: Callback (upval), GetCompositionLayoutModule (upval), ExpectFunction (upval), ValueSetsModule (upval), LayoutValueSetModule1 (upval)
		local _, _ = Callback()
		local CompositionLayoutModule = GetCompositionLayoutModule()
		ExpectFunction(GetCompositionLayoutModule()).toBe(CompositionLayoutModule)
		ExpectFunction(CompositionLayoutModule.values).toBe(ValueSetsModule.get(LayoutValueSetModule1))
		local _, _ = Callback()
		ExpectFunction(GetCompositionLayoutModule()).never.toBe(CompositionLayoutModule)
	end)
	ItFunction("resolves from the viewport, in design space at token scale 1.5", function()
		-- upvalues: Callback (upval), TokenScaleAtPreferenceModule (upval), GetCompositionLayoutModule (upval), ExpectFunction (upval), BreakpointModule (upval)
		local _, CallbackResult2 = Callback()
		CallbackResult2.setViewportSize(Vector2.new(500 * TokenScaleAtPreferenceModule(1), 800))
		CallbackResult2.setTokenScale(1)
		local CompositionLayoutModule = GetCompositionLayoutModule()
		ExpectFunction(CompositionLayoutModule.getBreakpoint(false)).toBe(BreakpointModule.Small)
		ExpectFunction(CompositionLayoutModule.getLayout(false).columns).toBe(6)
		CallbackResult2.setViewportSize(Vector2.new(1280 * TokenScaleAtPreferenceModule(1.5), 800))
		CallbackResult2.setTokenScale(1.5)
		ExpectFunction(CompositionLayoutModule.getBreakpoint(false)).toBe(BreakpointModule.Large)
	end)
	ItFunction("reads compact (the Sheet form) at XSmall and Small only", function()
		-- upvalues: Callback (upval), TokenScaleAtPreferenceModule (upval), ExpectFunction (upval), GetIsCompactBreakpointModule (upval)
		local _, CallbackResult2 = Callback()
		CallbackResult2.setViewportSize(Vector2.new(600 * TokenScaleAtPreferenceModule(1), 800))
		CallbackResult2.setTokenScale(1)
		ExpectFunction(GetIsCompactBreakpointModule(false)).toBe(true)
		CallbackResult2.setViewportSize(Vector2.new(601 * TokenScaleAtPreferenceModule(1), 800))
		CallbackResult2.setTokenScale(1)
		ExpectFunction(GetIsCompactBreakpointModule(false)).toBe(false)
	end)
	ItFunction("resolves the y breakpoint from the design-space height", function()
		-- upvalues: Callback (upval), GetCompositionLayoutModule (upval), ExpectFunction (upval), BreakpointModule (upval)
		local _, CallbackResult2 = Callback()
		CallbackResult2.setViewportSize(Vector2.new(1000, 600))
		local CompositionLayoutModule = GetCompositionLayoutModule()
		ExpectFunction(CompositionLayoutModule.getBreakpointY(false)).toBe(BreakpointModule.Small)
		CallbackResult2.setViewportSize(Vector2.new(1000, 601))
		ExpectFunction(CompositionLayoutModule.getBreakpointY(false)).toBe(BreakpointModule.Medium)
	end)
	ItFunction("derives a page's canvas and content from its region: capped at the max width, less both margins", function()
		-- upvalues: Callback (upval), TokenScaleAtPreferenceModule (upval), GetCompositionLayoutModule (upval), ResolveCanvasWidthsModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback()
		CallbackResult2.setViewportSize(Vector2.new(5000 * TokenScaleAtPreferenceModule(1), 800))
		CallbackResult2.setTokenScale(1)
		local CompositionLayoutModule = GetCompositionLayoutModule()
		local Margin = CompositionLayoutModule.getLayout(false).margin
		local Discovery = ResolveCanvasWidthsModule.canvas(CompositionLayoutModule, "discovery", 5000, false)
		ExpectFunction(Discovery).toBe(CompositionLayoutModule.getMaxWidths(false).discovery)
		ExpectFunction(ResolveCanvasWidthsModule.content(Discovery, Margin, false)).toBe(1920)
		ExpectFunction(ResolveCanvasWidthsModule.canvas(CompositionLayoutModule, "detail", 5000, false)).toBe(CompositionLayoutModule.getMaxWidths(false).detail)
		ExpectFunction(ResolveCanvasWidthsModule.canvas(CompositionLayoutModule, "discovery", 1200, false)).toBe(1200)
		ExpectFunction(ResolveCanvasWidthsModule.canvas(CompositionLayoutModule, "discovery", 0, false)).toBe(0)
		ExpectFunction(ResolveCanvasWidthsModule.content(0, Margin, true)).toBe(0)
		ExpectFunction(ResolveCanvasWidthsModule.content(Margin, Margin, true)).toBe(0)
		ExpectFunction(ResolveCanvasWidthsModule.content(Margin, Margin, false)).toBe(-Margin)
	end)
	ItFunction("returns max widths of base + 2x margin, scaled by the platform scale", function()
		-- upvalues: Callback (upval), TokenScaleAtPreferenceModule (upval), GetCompositionLayoutModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback()
		CallbackResult2.setViewportSize(Vector2.new(500 * TokenScaleAtPreferenceModule(1), 800))
		CallbackResult2.setTokenScale(1)
		local CompositionLayoutModule = GetCompositionLayoutModule()
		
		local function _()
			-- upvalues: CompositionLayoutModule (copy)
			return CompositionLayoutModule.getLayout(false).margin
		end
		
		ExpectFunction(CompositionLayoutModule.getMaxWidths(false)).toEqual({
			discovery = CompositionLayoutModule.getLayout(false).margin * 2 + 1920,
			detail = CompositionLayoutModule.getLayout(false).margin * 2 + 848
		})
		CallbackResult2.setViewportSize(Vector2.new(2000 * TokenScaleAtPreferenceModule(1), 800))
		CallbackResult2.setTokenScale(1)
		ExpectFunction(CompositionLayoutModule.getMaxWidths(false)).toEqual({
			discovery = CompositionLayoutModule.getLayout(false).margin * 2 + 1920,
			detail = CompositionLayoutModule.getLayout(false).margin * 2 + 848
		})
		CallbackResult2.setViewportSize(Vector2.new(600 * TokenScaleAtPreferenceModule(1.5), 800))
		CallbackResult2.setTokenScale(1.5)
		local KenScaleAtPreferenceModule: number = TokenScaleAtPreferenceModule(1.5)
		ExpectFunction(CompositionLayoutModule.getMaxWidths(false)).toEqual({
			discovery = 1920 * KenScaleAtPreferenceModule + CompositionLayoutModule.getLayout(false).margin * 2,
			detail = 848 * KenScaleAtPreferenceModule + CompositionLayoutModule.getLayout(false).margin * 2
		})
	end)
	ItFunction("builds getLayoutsAhead's computed on its first read, reuses it, and tracks the viewport width", function()
		-- upvalues: Callback (upval), TokenScaleAtPreferenceModule (upval), GetCompositionLayoutModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback()
		CallbackResult2.setViewportSize(Vector2.new(500 * TokenScaleAtPreferenceModule(1), 800))
		CallbackResult2.setTokenScale(1)
		local CompositionLayoutModule = GetCompositionLayoutModule()
		CompositionLayoutModule.getLayout(false)
		local CreateComputedFunction = SignalsModule.createComputed
		local Count = 0
		
		function SignalsModule.createComputed(...)
			-- upvalues: Count (ref), CreateComputedFunction (copy)
			Count += 1
			
			return CreateComputedFunction(...)
		end
		
		local Success, Result = pcall(function()
			-- upvalues: CompositionLayoutModule (copy), ExpectFunction (upval), Count (ref)
			local LayoutsAhead = CompositionLayoutModule.getLayoutsAhead(false)
			ExpectFunction(Count).toBe(1)
			ExpectFunction(CompositionLayoutModule.getLayoutsAhead(false)).toBe(LayoutsAhead)
			ExpectFunction(Count).toBe(1)
		end)
		SignalsModule.createComputed = CreateComputedFunction
		
		if not Success then
			error(Result)
		end
		local Computed = CreateComputedFunction(function(p1)
			-- upvalues: CompositionLayoutModule (copy)
			return CompositionLayoutModule.getLayoutsAhead(p1).viewportWidth
		end)
		ExpectFunction(Computed(false)).toBe(500)
		CallbackResult2.setViewportSize(Vector2.new(700 * TokenScaleAtPreferenceModule(1), 800))
		CallbackResult2.setTokenScale(1)
		ExpectFunction(Computed(false)).toBe(700)
		ExpectFunction(CompositionLayoutModule.getLayoutsAhead(false).viewportWidth).toBe(700)
	end)
	ItFunction("returns whole-pixel margins, gutters, peeks and max widths at a fractional token scale", function()
		-- upvalues: Callback (upval), GetCompositionLayoutModule (upval), TokenScaleAtPreferenceModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback()
		local CompositionLayoutModule = GetCompositionLayoutModule()
		
		for _, value in {
			360,
			500,
			1000,
			1400,
			2000
		} do
			CallbackResult2.setViewportSize(Vector2.new(value / 1.0667 * TokenScaleAtPreferenceModule(1.0667), 800))
			CallbackResult2.setTokenScale(1.0667)
			local Layout = CompositionLayoutModule.getLayout(false)
			local MaxWidths = CompositionLayoutModule.getMaxWidths(false)
			
			for _, value1 in {
				Layout.margin,
				Layout.gutter,
				Layout.carouselPeek,
				MaxWidths.discovery,
				MaxWidths.detail
			} do
				ExpectFunction(value1).toBe(UDim.new(0, value1).Offset)
			end
		end
	end)
end)
DescribeFunction("setupCompositionStyleRules", function()
	-- upvalues: ItFunction (copy), Callback (copy), TokenScaleAtPreferenceModule (copy), SetupCompositionStyleRulesModule (copy), GetCompositionLayoutModule (copy), ExpectFunction (copy), RuntimeHostModule (copy), CompositionTagsModule (copy)
	local function attributes(StyleSheet)
		return {
			discovery = StyleSheet:GetAttribute("CompositionMaxWidthDiscovery").X,
			detail = StyleSheet:GetAttribute("CompositionMaxWidthDetail").X,
			clipDetail = StyleSheet:GetAttribute("CompositionClipThresholdDetail").X
		}
	end
	
	ItFunction("sets the max widths and clip thresholds and updates them on breakpoint change", function()
		-- upvalues: Callback (upval), TokenScaleAtPreferenceModule (upval), SetupCompositionStyleRulesModule (upval), GetCompositionLayoutModule (upval), ExpectFunction (upval), attributes (copy)
		local _, CallbackResult2 = Callback()
		CallbackResult2.setViewportSize(Vector2.new(500 * TokenScaleAtPreferenceModule(1), 800))
		CallbackResult2.setTokenScale(1)
		local StyleSheet = Instance.new("StyleSheet")
		local SetupCompositionStyleRulesModuleResult: () -> () = SetupCompositionStyleRulesModule(StyleSheet)
		local GetMaxWidthsFunction = GetCompositionLayoutModule().getMaxWidths
		local MaxWidths = GetMaxWidthsFunction(false)
		ExpectFunction((attributes(StyleSheet))).toEqual({
			discovery = MaxWidths.discovery,
			detail = MaxWidths.detail,
			clipDetail = MaxWidths.detail
		})
		CallbackResult2.setViewportSize(Vector2.new(2000 * TokenScaleAtPreferenceModule(1), 800))
		CallbackResult2.setTokenScale(1)
		local MaxWidths1 = GetMaxWidthsFunction(false)
		ExpectFunction(MaxWidths1.discovery).never.toBe(MaxWidths.discovery)
		ExpectFunction((attributes(StyleSheet))).toEqual({
			discovery = MaxWidths1.discovery,
			detail = MaxWidths1.detail,
			clipDetail = MaxWidths1.detail
		})
		SetupCompositionStyleRulesModuleResult()
		CallbackResult2.setViewportSize(Vector2.new(500 * TokenScaleAtPreferenceModule(1), 800))
		CallbackResult2.setTokenScale(1)
		ExpectFunction(attributes(StyleSheet).discovery).toBe(MaxWidths1.discovery)
		StyleSheet:Destroy()
	end)
	ItFunction("scales the max widths by the platform scale (token scale 1.5)", function()
		-- upvalues: RuntimeHostModule (upval), Callback (upval), TokenScaleAtPreferenceModule (upval), SetupCompositionStyleRulesModule (upval), GetCompositionLayoutModule (upval), ExpectFunction (upval), attributes (copy)
		local CallbackResult2 = nil
		if RuntimeHostModule then
			local _
			_, CallbackResult2 = Callback(nil, nil, RuntimeHostModule)
		else
			local _
			_, CallbackResult2 = Callback()
		end
		CallbackResult2.setViewportSize(Vector2.new(600 * TokenScaleAtPreferenceModule(1.5), 800))
		CallbackResult2.setTokenScale(1.5)
		local StyleSheet = Instance.new("StyleSheet")
		local SetupCompositionStyleRulesModuleResult: () -> () = SetupCompositionStyleRulesModule(StyleSheet)
		local KenScaleAtPreferenceModule: number = TokenScaleAtPreferenceModule(1.5)
		local ScaledMargin = 2 * GetCompositionLayoutModule().getLayout(false).margin
		local NewKenScaleAtPreferenceModule = 848 * KenScaleAtPreferenceModule + ScaledMargin
		ExpectFunction((attributes(StyleSheet))).toEqual({
			discovery = 1920 * KenScaleAtPreferenceModule + ScaledMargin,
			detail = NewKenScaleAtPreferenceModule,
			clipDetail = NewKenScaleAtPreferenceModule
		})
		SetupCompositionStyleRulesModuleResult()
		StyleSheet:Destroy()
	end)
	ItFunction("installs no geometry rules on the content region tags, only the clip queries", function()
		-- upvalues: Callback (upval), SetupCompositionStyleRulesModule (upval), CompositionTagsModule (upval), ExpectFunction (upval)
		local _, _ = Callback()
		local StyleSheet = Instance.new("StyleSheet")
		local SetupCompositionStyleRulesModuleResult: () -> () = SetupCompositionStyleRulesModule(StyleSheet)
		local List = {}
		
		for _, child in StyleSheet:GetChildren() do
			table.insert(List, child.Selector)
		end
		table.sort(List)
		local Body = CompositionTagsModule.ContentRegion.Body
		local Detail = CompositionTagsModule.Layout.Detail
		local ClipAtMaxWidth = CompositionTagsModule.Utility.ClipAtMaxWidth
		ExpectFunction(List).toEqual({
			`.{Body}::StyleQuery #CompositionAtMaxWidthDiscovery`,
			`.{Body}::StyleQuery #CompositionNotAtMaxWidthDiscovery`,
			`.{Detail} >> .{Body}::StyleQuery #CompositionAtMaxWidthDetail`,
			`.{Detail} >> .{Body}::StyleQuery #CompositionNotAtMaxWidthDetail`,
			`@CompositionAtMaxWidthDetail >> .{ClipAtMaxWidth}`,
			`@CompositionAtMaxWidthDiscovery >> .{ClipAtMaxWidth}`
		})
		SetupCompositionStyleRulesModuleResult()
		StyleSheet:Destroy()
	end)
end)
DescribeFunction("layout value sets", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), LayoutValueSetModule1 (copy), LayoutValueSetModule (copy), ValueSetsModule (copy), BreakpointModule (copy), config (copy), Callback (copy), GetCompositionLayoutModule (copy), config1 (copy)
	ItFunction("selects LuaAppsLive, the default (the one line)", function()
		-- upvalues: ExpectFunction (upval), LayoutValueSetModule1 (upval), LayoutValueSetModule (upval)
		ExpectFunction(LayoutValueSetModule1).toBe("LuaAppsLive")
		ExpectFunction(LayoutValueSetModule).toBe("LuaAppsLive")
	end)
	ItFunction("LuaAppsLive: today's tiers and presets at every breakpoint", function()
		-- upvalues: ValueSetsModule (upval), ExpectFunction (upval), BreakpointModule (upval), config (upval)
		local LuaAppsLive = ValueSetsModule.get("LuaAppsLive")
		local List = {}
		
		for _, value in {
			360, 361, 600, 601, 1140, 1141, 1520, 1521, 1920, 1921
		} do
			table.insert(List, LuaAppsLive.resolveBreakpoint(value))
		end
		ExpectFunction(List).toEqual({
			BreakpointModule.XSmall, BreakpointModule.Small, BreakpointModule.Small,
			BreakpointModule.Medium, BreakpointModule.Medium, BreakpointModule.Large,
			BreakpointModule.Large, BreakpointModule.XLarge, BreakpointModule.XLarge,
			BreakpointModule.XXLarge
		})
		
		for i, value1 in {
			[BreakpointModule.XSmall] = { margin = 12, gutter = 8, columns = 3, carouselPeek = 24 },
			[BreakpointModule.Small] = { margin = 16, gutter = 12, columns = 6, carouselPeek = 32 },
			[BreakpointModule.Medium] = { margin = 32, gutter = 16, columns = 12, carouselPeek = 0 },
			[BreakpointModule.Large] = { margin = 32, gutter = 16, columns = 12, carouselPeek = 0 },
			[BreakpointModule.XLarge] = { margin = 64, gutter = 20, columns = 12, carouselPeek = 0 },
			[BreakpointModule.XXLarge] = { margin = 64, gutter = 20, columns = 12, carouselPeek = 0 }
		} do
			ExpectFunction(LuaAppsLive.getBaseConfig(i, config)).toEqual(value1)
		end
	end)
	ItFunction("LuaAppsLive: today's max widths, regions, split pane, compact width and y tiers", function()
		-- upvalues: ValueSetsModule (upval), ExpectFunction (upval), BreakpointModule (upval)
		local LuaAppsLive = ValueSetsModule.get("LuaAppsLive")
		ExpectFunction(LuaAppsLive.maxWidths).toEqual({ discovery = 1920, detail = 848 })
		ExpectFunction(LuaAppsLive.supportRegion).toEqual({ widthScale = 0.33, minWidth = 355 })
		ExpectFunction(LuaAppsLive.splitPane).toEqual({ minWidth = 800, collapsedBelow = BreakpointModule.Large })
		ExpectFunction(LuaAppsLive.compactMaxWidth).toBe(600)
		ExpectFunction(LuaAppsLive.transientWidths).toEqual({
			sheetWidthMedium = 480,
			sheetWidthLarge = 640,
			drawerWidthMedium = 320
		})
		ExpectFunction({
			LuaAppsLive.resolveBreakpointY(600),
			LuaAppsLive.resolveBreakpointY(601)
		}).toEqual({ BreakpointModule.Small, BreakpointModule.Medium })
	end)
	ItFunction("swapping the set swaps every value: both sets declare each field, and the store reads the active one", function()
		-- upvalues: ValueSetsModule (upval), ExpectFunction (upval), Callback (upval), GetCompositionLayoutModule (upval), LayoutValueSetModule1 (upval)
		local LuaAppsLive = ValueSetsModule.get("LuaAppsLive")
		local AppFrameworkSpecification = ValueSetsModule.get("AppFrameworkSpecification")
		
		for i in LuaAppsLive do
			ExpectFunction(AppFrameworkSpecification[i]).never.toBeNil()
		end
		for i1 in AppFrameworkSpecification do
			ExpectFunction(LuaAppsLive[i1]).never.toBeNil()
		end
		local _, _ = Callback()
		ExpectFunction(GetCompositionLayoutModule().values).toBe(ValueSetsModule.get(LayoutValueSetModule1))
	end)
	ItFunction("AppFrameworkSpecification: tier edges and ADA-006 values", function()
		-- upvalues: ValueSetsModule (upval), config1 (upval), ExpectFunction (upval)
		local AppFrameworkSpecification = ValueSetsModule.get("AppFrameworkSpecification")
		
		local function _(p1)
			-- upvalues: AppFrameworkSpecification (copy), config1 (upval)
			local BaseConfig = AppFrameworkSpecification.getBaseConfig(AppFrameworkSpecification.resolveBreakpoint(p1), config1)
			
			return {
				BaseConfig.margin,
				BaseConfig.gutter,
				BaseConfig.carouselPeek
			}
		end
		
		local BaseConfig = AppFrameworkSpecification.getBaseConfig(AppFrameworkSpecification.resolveBreakpoint(0), config1)
		ExpectFunction({
			BaseConfig.margin,
			BaseConfig.gutter,
			BaseConfig.carouselPeek
		}).toEqual({ 12, 8, 36 })
		local BaseConfig1 = AppFrameworkSpecification.getBaseConfig(AppFrameworkSpecification.resolveBreakpoint(351), config1)
		ExpectFunction({
			BaseConfig1.margin,
			BaseConfig1.gutter,
			BaseConfig1.carouselPeek
		}).toEqual({ 12, 8, 36 })
		local BaseConfig2 = AppFrameworkSpecification.getBaseConfig(AppFrameworkSpecification.resolveBreakpoint(352), config1)
		ExpectFunction({
			BaseConfig2.margin,
			BaseConfig2.gutter,
			BaseConfig2.carouselPeek
		}).toEqual({ 20, 12, 60 })
		local BaseConfig3 = AppFrameworkSpecification.getBaseConfig(AppFrameworkSpecification.resolveBreakpoint(607), config1)
		ExpectFunction({
			BaseConfig3.margin,
			BaseConfig3.gutter,
			BaseConfig3.carouselPeek
		}).toEqual({ 20, 12, 60 })
		local BaseConfig4 = AppFrameworkSpecification.getBaseConfig(AppFrameworkSpecification.resolveBreakpoint(608), config1)
		ExpectFunction({
			BaseConfig4.margin,
			BaseConfig4.gutter,
			BaseConfig4.carouselPeek
		}).toEqual({ 24, 12, 0 })
		local BaseConfig5 = AppFrameworkSpecification.getBaseConfig(AppFrameworkSpecification.resolveBreakpoint(1119), config1)
		ExpectFunction({
			BaseConfig5.margin,
			BaseConfig5.gutter,
			BaseConfig5.carouselPeek
		}).toEqual({ 24, 12, 0 })
		local BaseConfig6 = AppFrameworkSpecification.getBaseConfig(AppFrameworkSpecification.resolveBreakpoint(1120), config1)
		ExpectFunction({
			BaseConfig6.margin,
			BaseConfig6.gutter,
			BaseConfig6.carouselPeek
		}).toEqual({ 32, 16, 0 })
		local BaseConfig7 = AppFrameworkSpecification.getBaseConfig(AppFrameworkSpecification.resolveBreakpoint(1631), config1)
		ExpectFunction({
			BaseConfig7.margin,
			BaseConfig7.gutter,
			BaseConfig7.carouselPeek
		}).toEqual({ 32, 16, 0 })
		local BaseConfig8 = AppFrameworkSpecification.getBaseConfig(AppFrameworkSpecification.resolveBreakpoint(1632), config1)
		ExpectFunction({
			BaseConfig8.margin,
			BaseConfig8.gutter,
			BaseConfig8.carouselPeek
		}).toEqual({ 40, 16, 0 })
		local BaseConfig9 = AppFrameworkSpecification.getBaseConfig(AppFrameworkSpecification.resolveBreakpoint(3000), config1)
		ExpectFunction({
			BaseConfig9.margin,
			BaseConfig9.gutter,
			BaseConfig9.carouselPeek
		}).toEqual({ 40, 16, 0 })
	end)
	ItFunction("AppFrameworkSpecification: the meridian is 0 wherever the margin is 32 or more (ADA-008)", function()
		-- upvalues: ValueSetsModule (upval), config1 (upval), ExpectFunction (upval)
		local AppFrameworkSpecification = ValueSetsModule.get("AppFrameworkSpecification")
		
		for i = 0, 3200, 8 do
			local BaseConfig = AppFrameworkSpecification.getBaseConfig(AppFrameworkSpecification.resolveBreakpoint(i), config1)
			
			if BaseConfig.margin >= 32 then
				ExpectFunction(BaseConfig.carouselPeek).toBe(0)
			end
		end
	end)
	ItFunction("AppFrameworkSpecification: never resolves XXLarge", function()
		-- upvalues: ValueSetsModule (upval), ExpectFunction (upval), BreakpointModule (upval)
		ExpectFunction(ValueSetsModule.get("AppFrameworkSpecification").resolveBreakpoint(100000)).toBe(BreakpointModule.XLarge)
	end)
	
	for _, value in { "LuaAppsLive", "AppFrameworkSpecification" } do
		ItFunction(`{value}: breakpointStarts are ascending and match resolveBreakpoint`, function()
			-- upvalues: ValueSetsModule (upval), value (copy), ExpectFunction (upval)
			local GetResult = ValueSetsModule.get(value)
			local Width = -1
			local ResolveBreakpointResult = GetResult.resolveBreakpoint(0)
			ExpectFunction(#GetResult.breakpointStarts > 0).toBe(true)
			
			for _, breakpointStart in GetResult.breakpointStarts do
				ExpectFunction(Width < breakpointStart.width).toBe(true)
				ExpectFunction(breakpointStart.breakpoint).never.toBe(ResolveBreakpointResult)
				ExpectFunction(GetResult.resolveBreakpoint(breakpointStart.width + 1)).toBe(breakpointStart.breakpoint)
				ExpectFunction(GetResult.resolveBreakpoint(breakpointStart.width - 1)).never.toBe(breakpointStart.breakpoint)
				Width = breakpointStart.width
				ResolveBreakpointResult = breakpointStart.breakpoint
			end
		end)
	end
end)
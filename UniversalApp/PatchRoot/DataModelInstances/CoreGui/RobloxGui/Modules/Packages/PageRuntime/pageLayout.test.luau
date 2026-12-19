local Parent = script:FindFirstAncestor("PageRuntime").Parent
local CompositionTagsModule = require(Parent.AppComposition.CompositionTags)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ContentOfModule = require(Parent.PageRuntime.contentOf)
local CreateChromeClearanceFunction = require(Parent.PageRuntime.createChromeClearance).createChromeClearance
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local ResolveCompositionTagsModule = require(Parent.PageRuntime.resolveCompositionTags)
local SignalsModule = require(Parent.Signals)
local ComputeChromeDisplacementModule = require(script.Parent.computeChromeDisplacement)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function resourceFor(Layout)
	-- upvalues: CreatePageFunction (copy), JsonAdapterModule (copy)
	return (CreatePageFunction({
		definition = table.freeze({ name = "Layout", layout = Layout }),
		adapter = JsonAdapterModule
	}))
end

DescribeFunction("PageResource.layout", function()
	-- upvalues: ItFunction (copy), Callback (copy), ExpectFunction (copy), resourceFor (copy)
	ItFunction("fills AppPageShell's defaults when the page definition has no layout", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), resourceFor (upval)
		Callback()
		ExpectFunction(resourceFor(nil).layout).toEqual({
			content = "scroll",
			contentDefault = "scroll",
			composition = "discovery",
			sticky = false,
			pullToRefresh = false,
			padding = { top = 0, bottom = 0, stickyTop = 0 }
		})
	end)
	ItFunction("carries the page definition's layout", function()
		-- upvalues: Callback (upval), resourceFor (upval), ExpectFunction (upval)
		Callback()
		ExpectFunction(resourceFor({
			content = "scroll",
			composition = "detail",
			sticky = true,
			endReachedThreshold = 300,
			pullToRefresh = true,
			padding = { top = 24 }
		}).layout).toEqual({
			content = "scroll",
			contentDefault = "scroll",
			composition = "detail",
			sticky = true,
			endReachedThreshold = 300,
			pullToRefresh = true,
			padding = { top = 24, bottom = 0, stickyTop = 0 }
		})
	end)
	ItFunction("carries the List content mode", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), resourceFor (upval)
		Callback()
		ExpectFunction(resourceFor({ content = "list", composition = "discovery" }).layout.content).toBe("list")
	end)
end)
DescribeFunction("resolveCompositionTags", function()
	-- upvalues: ItFunction (copy), ResolveCompositionTagsModule (copy), ExpectFunction (copy), CompositionTagsModule (copy)
	ItFunction("tags the root with the content region and its layout, and the body region", function()
		-- upvalues: ResolveCompositionTagsModule (upval), ExpectFunction (upval), CompositionTagsModule (upval)
		local Discovery = ResolveCompositionTagsModule("discovery")
		ExpectFunction(Discovery.root).toBe(`{CompositionTagsModule.ContentRegion.Root} {CompositionTagsModule.Layout.Discovery}`)
		ExpectFunction(Discovery.body).toBe(CompositionTagsModule.ContentRegion.Body)
		ExpectFunction(ResolveCompositionTagsModule("detail").root).toBe(`{CompositionTagsModule.ContentRegion.Root} {CompositionTagsModule.Layout.Detail}`)
	end)
	ItFunction("returns no tags when the page opts out", function()
		-- upvalues: ExpectFunction (upval), ResolveCompositionTagsModule (upval)
		ExpectFunction(ResolveCompositionTagsModule("none")).toEqual({})
	end)
end)
DescribeFunction("createChromeClearance", function()
	-- upvalues: ItFunction (copy), CreateChromeLayoutStoreModule (copy), CreateChromeClearanceFunction (copy), ExpectFunction (copy), ComputeChromeDisplacementModule (copy)
	ItFunction("keeps static chrome (no live height) in place", function()
		-- upvalues: CreateChromeLayoutStoreModule (upval), CreateChromeClearanceFunction (upval), ExpectFunction (upval)
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(56)
		local ChromeClearance = CreateChromeClearanceFunction(ChromeLayoutStoreModule)
		ExpectFunction(ChromeClearance.getHeight(false)).toBe(56)
		ExpectFunction(ChromeClearance.getIsLive(false)).toBe(false)
		ExpectFunction(ChromeClearance.getDisplacement(false)).toBe(0)
	end)
	ItFunction("follows scroll-away chrome over its whole inset by default, in whole pixels", function()
		-- upvalues: CreateChromeLayoutStoreModule (upval), CreateChromeClearanceFunction (upval), ExpectFunction (upval)
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(56)
		ChromeLayoutStoreModule.setLiveHeight(56)
		local ChromeClearance = CreateChromeClearanceFunction(ChromeLayoutStoreModule)
		ExpectFunction(ChromeClearance.getTravel(false)).toBe(56)
		
		for i, value in { [56] = 0, [28] = 28, [27.5] = 29, [0] = 56 } do
			ChromeLayoutStoreModule.setLiveHeight(i)
			ExpectFunction(ChromeClearance.getDisplacement(false)).toBe(value)
		end
	end)
	ItFunction("moves the whole header travel under a notch: the gui already excludes the inset, so no term", function()
		-- upvalues: CreateChromeLayoutStoreModule (upval), CreateChromeClearanceFunction (upval), ExpectFunction (upval), ComputeChromeDisplacementModule (upval)
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(64)
		ChromeLayoutStoreModule.setScrollAwayHeight(64)
		ChromeLayoutStoreModule.setLiveHeight(0)
		ExpectFunction(CreateChromeClearanceFunction(ChromeLayoutStoreModule).getDisplacement(false)).toBe(64)
		ExpectFunction(ComputeChromeDisplacementModule(0, 30, 56)).toBe(30)
	end)
	ItFunction("has nothing to move without clearance", function()
		-- upvalues: CreateChromeLayoutStoreModule (upval), ExpectFunction (upval), CreateChromeClearanceFunction (upval)
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setLiveHeight(0)
		ExpectFunction(CreateChromeClearanceFunction(ChromeLayoutStoreModule).getIsLive(false)).toBe(false)
		ExpectFunction(CreateChromeClearanceFunction(nil).getHeight(false)).toBe(0)
	end)
end)
DescribeFunction("PageRuntime.contentOf", function()
	-- upvalues: ItFunction (copy), Callback (copy), resourceFor (copy), ExpectFunction (copy), ContentOfModule (copy), SignalsModule (copy)
	ItFunction("is constant for scroll and list, and a surfacing page's default until its ViewModel has a mode", function()
		-- upvalues: Callback (upval), resourceFor (upval), ExpectFunction (upval), ContentOfModule (upval), SignalsModule (upval)
		Callback()
		local Layout = resourceFor({ content = "surfacing", contentDefault = "list" }).layout
		ExpectFunction(ContentOfModule({}, Layout)(false)).toBe("list")
		local Scroll, Scroll2 = SignalsModule.createSignal("scroll")
		ExpectFunction(ContentOfModule({ content = Scroll }, Layout)(false)).toBe("scroll")
		Scroll2("list")
		ExpectFunction(ContentOfModule({ content = Scroll }, Layout)(false)).toBe("list")
		ExpectFunction(ContentOfModule({ content = Scroll }, resourceFor({ content = "scroll" }).layout)(false)).toBe("scroll")
	end)
end)
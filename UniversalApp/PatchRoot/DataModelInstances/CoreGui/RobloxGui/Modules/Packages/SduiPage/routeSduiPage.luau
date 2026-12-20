local Parent = script:FindFirstAncestor("SduiPage").Parent
local PageFieldReadersModule = require(Parent.PageRuntime.pageFieldReaders)
local PageRuntimeErrorsModule = require(Parent.PageRuntime.Generated.PageRuntimeErrors)
local CreateSduiPageResourceModule = require(script.Parent.createSduiPageResource)
local CreateSduiEntryViewModelModule = require(script.Parent.createSduiEntryViewModel)
local ResolveIsStubModule = require(script.Parent.resolveIsStub)

return function(Definition, p1)
	-- upvalues: PageFieldReadersModule (copy), ResolveIsStubModule (copy), CreateSduiPageResourceModule (copy), CreateSduiEntryViewModelModule (copy), PageRuntimeErrorsModule (copy)
	local Extensions = p1.extensions
	local PageFieldReadersModuleResult = PageFieldReadersModule()
	
	local function defaultPreload(p2)
		-- upvalues: ResolveIsStubModule (upval), Extensions (copy), CreateSduiPageResourceModule (upval), Definition (copy)
		if not ResolveIsStubModule(Extensions, p2.routeParameters) then
			CreateSduiPageResourceModule(Definition, Extensions, p2.routeParameters).preload(p2)
			
			return
		end
	end
	
	local function defaultCreateEntryViewModel(Entry, ShellContext)
		-- upvalues: CreateSduiEntryViewModelModule (upval), Definition (copy), p1 (copy), Extensions (copy), PageFieldReadersModuleResult (copy)
		return (CreateSduiEntryViewModelModule({
			definition = Definition,
			page = {
				viewModel = p1.viewModel,
				data = Extensions,
				hasBodyReplacement = p1.view ~= nil and p1.view.bodyReplacement ~= nil
			},
			fieldReaders = PageFieldReadersModuleResult,
			entry = Entry,
			shellContext = ShellContext
		}))
	end
	
	local RouteViewResult = nil
	
	local function defaultRouteView()
		-- upvalues: RouteViewResult (ref), p1 (copy), Definition (copy), PageRuntimeErrorsModule (upval), Extensions (copy)
		if RouteViewResult == nil then
			local StickyHeader = if p1.view then p1.view.stickyHeader else nil
			local Layout = Definition.layout
			
			if Layout ~= nil and Layout.sticky == true and StickyHeader == nil then
				PageRuntimeErrorsModule.report("layout", `{Definition.name}: layout.sticky is set but the page gives no view.stickyHeader`)
			end
			RouteViewResult = p1.runtime.react().routeView(Definition, {
				data = Extensions,
				stickyHeader = StickyHeader,
				bodyReplacement = if p1.view then p1.view.bodyReplacement else nil
			})
		end
		return RouteViewResult
	end
	
	return table.freeze({
		createEntryViewModel = function(p2, ShellContext)
			-- upvalues: p1 (copy), defaultCreateEntryViewModel (copy)
			local CreateEntryViewModelFunction = p1.extensions.createEntryViewModel
			
			return if CreateEntryViewModelFunction == nil then defaultCreateEntryViewModel(p2, ShellContext) else CreateEntryViewModelFunction(p2, function(p3)
				-- upvalues: defaultCreateEntryViewModel (upval), ShellContext (copy)
				return (defaultCreateEntryViewModel(p3, ShellContext))
			end)
		end,
		preload = function(p2)
			-- upvalues: p1 (copy), ResolveIsStubModule (upval), Extensions (copy), CreateSduiPageResourceModule (upval), Definition (copy), defaultPreload (copy)
			local PreloadFunction: (any, any) -> () = p1.extensions.preload
			
			if PreloadFunction ~= nil then
				PreloadFunction(p2, defaultPreload)
				
				return
			end
			if not ResolveIsStubModule(Extensions, p2.routeParameters) then
				CreateSduiPageResourceModule(Definition, Extensions, p2.routeParameters).preload(p2)
				
				return
			end
		end,
		react = function()
			-- upvalues: defaultRouteView (copy), p1 (copy)
			local DefaultRouteViewResult = defaultRouteView()
			local RouteViewFunction = p1.extensions.routeView
			
			return if RouteViewFunction == nil then DefaultRouteViewResult else RouteViewFunction(DefaultRouteViewResult)
		end,
		fixtures = p1.fixtures
	})
end
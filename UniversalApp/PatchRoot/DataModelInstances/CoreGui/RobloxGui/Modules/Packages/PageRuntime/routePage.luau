local Parent = script:FindFirstAncestor("PageRuntime").Parent
local CreateEntryValueModule = require(Parent.Host.createEntryValue)
local CreateFollowingResourceModule = require(Parent.PageRuntime.createFollowingResource)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreateRouteResourceSwitchModule = require(Parent.PageRuntime.createRouteResourceSwitch)
local DeriveDataKeyModule = require(Parent.PageRuntime.deriveDataKey)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageFieldReadersModule = require(Parent.PageRuntime.pageFieldReaders)
local PageRuntimeErrorsModule = require(Parent.PageRuntime.Generated.PageRuntimeErrors)
local SignalsModule = require(Parent.Signals)
local WithDeclaredRequestModule = require(Parent.PageRuntime.withDeclaredRequest)

local function holdSubtabRow(p1, Subtabs, SubtabRowResult, Callback)
	-- upvalues: Parent (copy), SignalsModule (copy)
	local Page = p1.page
	local EntryKey = p1.entryKey
	
	if Subtabs ~= nil and Page ~= nil and EntryKey ~= nil then
		local LocalizationStore = require(Parent.Localization.createLocalizationStore).getLocalizationStore()
		local Computed = SignalsModule.createComputed(function(p2)
			-- upvalues: LocalizationStore (copy), Subtabs (copy)
			LocalizationStore.getLocaleId(p2)
			local List = {}
			
			for _, value in Subtabs.visible() do
				table.insert(List, {
					id = value.route,
					text = LocalizationStore.getText(value.labelKey)(false)
				})
			end
			return List
		end)
		p1.scope.onDispose(Callback(EntryKey, SubtabRowResult.attach(p1, (SignalsModule.createComputed(function(p3)
			-- upvalues: Computed (copy), Subtabs (copy), Page (copy)
			return {
				subtabs = Computed(p3),
				activeId = Subtabs.selectedSubtab(p3),
				onActivated = Subtabs.pressSubtab,
				width = Page.contentWidth
			}
		end)))))
		
		return
	end
end

return function(Definition, p2, p3)
	-- upvalues: PageFieldReadersModule (copy), CreateEntryValueModule (copy), PageRuntimeErrorsModule (copy), holdSubtabRow (copy), GetRuntimeHostFunction (copy), WithDeclaredRequestModule (copy), JsonAdapterModule (copy), CreatePageFunction (copy), DeriveDataKeyModule (copy), CreateFollowingResourceModule (copy), CreateRouteResourceSwitchModule (copy), CreateEntryViewModelModule (copy)
	local PageFieldReadersModuleResult = PageFieldReadersModule()
	local EntryValueModule = if p3 == nil then nil else CreateEntryValueModule()
	local Layout = Definition.layout
	
	if Layout ~= nil and Layout.sticky == true and p2.view.stickyHeader == nil then
		PageRuntimeErrorsModule.report("layout", `{Definition.name}: layout.sticky is set but the page gives no view.stickyHeader`)
	end
	local function _(p4, p5)
		-- upvalues: p2 (copy), p3 (copy), EntryValueModule (copy), holdSubtabRow (upval)
		local ViewModelResult = p2.viewModel(p4)
		
		if p3 ~= nil and EntryValueModule ~= nil then
			holdSubtabRow(p4, p5.subtabs, p3.subtabRow(), EntryValueModule.hold)
		end
		return ViewModelResult
	end
	
	local function defaultCreateEntryViewModel(Entry, ShellContext)
		-- upvalues: Definition (copy), GetRuntimeHostFunction (upval), p2 (copy), WithDeclaredRequestModule (upval), JsonAdapterModule (upval), CreatePageFunction (upval), DeriveDataKeyModule (upval), CreateFollowingResourceModule (upval), CreateRouteResourceSwitchModule (upval), CreateEntryViewModelModule (upval), p3 (copy), EntryValueModule (copy), holdSubtabRow (upval), PageFieldReadersModuleResult (copy)
		local MountExposures = Definition.mountExposures
		
		if MountExposures ~= nil then
			local Experiments = GetRuntimeHostFunction().experiments
			
			for _, mountExposure in MountExposures do
				Experiments.logExposure(mountExposure.layer, mountExposure.kind)
			end
		end
		local AdapterFunction = p2.extensions.adapter
		local BeforePageBuildFunction = p2.extensions.beforePageBuild
		
		local function resourceFor(RouteParameters)
			-- upvalues: WithDeclaredRequestModule (upval), Definition (upval), JsonAdapterModule (upval), BeforePageBuildFunction (copy), CreatePageFunction (upval), DeriveDataKeyModule (upval), AdapterFunction (copy)
			local WithDeclaredRequestModuleResult = WithDeclaredRequestModule(Definition, RouteParameters, JsonAdapterModule)
			
			return CreatePageFunction({
				definition = Definition,
				key = DeriveDataKeyModule(Definition, RouteParameters),
				adapter = if AdapterFunction == nil then WithDeclaredRequestModuleResult else AdapterFunction(Definition, RouteParameters, WithDeclaredRequestModuleResult),
				beforePageBuild = if BeforePageBuildFunction == nil then nil else function(p4, p5)
					-- upvalues: BeforePageBuildFunction (copy), RouteParameters (copy)
					BeforePageBuildFunction(p4, RouteParameters, p5)
				end
			})
		end
		
		return CreateEntryViewModelModule({
			resource = if DeriveDataKeyModule(Definition, Entry.routeParameters) == nil then resourceFor(Entry.routeParameters) else CreateFollowingResourceModule({
				current = CreateRouteResourceSwitchModule({
					routeParameters = ShellContext.routeParameters,
					keyOf = function(p4)
						-- upvalues: DeriveDataKeyModule (upval), Definition (upval)
						return DeriveDataKeyModule(Definition, p4)
					end,
					resourceFor = resourceFor
				}),
				entryKey = Entry.key,
				entryScope = Entry.scope
			}),
			create = function(p4)
				-- upvalues: ShellContext (copy), p2 (upval), p3 (upval), EntryValueModule (upval), holdSubtabRow (upval)
				local ViewModelResult = p2.viewModel(p4)
				
				if p3 ~= nil and EntryValueModule ~= nil then
					holdSubtabRow(p4, ShellContext.subtabs, p3.subtabRow(), EntryValueModule.hold)
				end
				return ViewModelResult
			end,
			fieldReaders = {
				content = PageFieldReadersModuleResult.content,
				declaredContent = PageFieldReadersModuleResult.declaredContent
			},
			entry = Entry,
			shellContext = ShellContext
		})
	end
	
	local v1 = nil
	
	local _ = function()
		-- upvalues: v1 (ref), p2 (copy)
		local V22 = v1 or p2.runtime.react()
		v1 = V22
		
		return V22
	end
	
	local RouteViewResult = nil
	
	local function defaultRouteView()
		-- upvalues: RouteViewResult (ref), v1 (ref), p2 (copy), Definition (copy), PageFieldReadersModuleResult (copy)
		if RouteViewResult == nil then
			local V22 = v1 or p2.runtime.react()
			v1 = V22
			RouteViewResult = V22.routeView({
				definition = Definition,
				fieldReaders = PageFieldReadersModuleResult,
				view = p2.view.react,
				stickyHeader = p2.view.stickyHeader,
				rows = if p2.rows == nil then nil else p2.rows.react
			})
		end
		return RouteViewResult
	end
	
	local Footer = p2.view.footer
	local FooterResult = nil
	local SubtabRowResult = nil
	
	return table.freeze({
		createEntryViewModel = function(p4, ShellContext)
			-- upvalues: p2 (copy), defaultCreateEntryViewModel (copy)
			local CreateEntryViewModelFunction = p2.extensions.createEntryViewModel
			
			return if CreateEntryViewModelFunction == nil then defaultCreateEntryViewModel(p4, ShellContext) else CreateEntryViewModelFunction(p4, function(p5)
				-- upvalues: defaultCreateEntryViewModel (upval), ShellContext (copy)
				return defaultCreateEntryViewModel(p5, ShellContext)
			end)
		end,
		react = function()
			-- upvalues: defaultRouteView (copy), p2 (copy)
			local DefaultRouteViewResult = defaultRouteView()
			local RouteViewFunction = p2.extensions.routeView
			
			return if RouteViewFunction == nil then DefaultRouteViewResult else RouteViewFunction(DefaultRouteViewResult)
		end,
		slots = if Footer == nil then nil else {
			footer = {
				react = function()
					-- upvalues: FooterResult (ref), v1 (ref), p2 (copy), Footer (copy)
					if FooterResult == nil then
						local V22 = v1 or p2.runtime.react()
						v1 = V22
						FooterResult = V22.footer(Footer)
					end
					return FooterResult
				end
			}
		},
		subtabRow = if p3 == nil or EntryValueModule == nil then nil else {
			react = function()
				-- upvalues: SubtabRowResult (ref), v1 (ref), p2 (copy), EntryValueModule (copy)
				if SubtabRowResult == nil then
					local V22 = v1 or p2.runtime.react()
					v1 = V22
					SubtabRowResult = V22.subtabRow(EntryValueModule.valueOf)
				end
				return SubtabRowResult
			end
		}
	})
end
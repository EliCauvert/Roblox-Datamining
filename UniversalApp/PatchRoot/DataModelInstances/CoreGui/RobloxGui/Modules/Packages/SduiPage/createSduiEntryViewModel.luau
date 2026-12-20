local Parent = script:FindFirstAncestor("SduiPage").Parent
local CreateFollowingResourceModule = require(Parent.PageRuntime.createFollowingResource)
local CreateRouteResourceSwitchModule = require(Parent.PageRuntime.createRouteResourceSwitch)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local CreateSduiPageResourceModule = require(script.Parent.createSduiPageResource)
local GetSduiDefinitionModule = require(script.Parent.getSduiDefinition)
local PageResourcesModule = require(script.Parent.pageResources)
local ResolveDataKeyModule = require(script.Parent.resolveDataKey)
local ResolveIsStubModule = require(script.Parent.resolveIsStub)
local config = {
	sduiRoot = true,
	hasRoot = true,
	isEmpty = true,
	sdui = true,
	content = true,
	listItems = true,
	listOverscan = true,
	listMounts = true,
	listSidecar = true,
	componentReady = true,
	reportCommitted = true
}

return function(p1)
	-- upvalues: GetSduiDefinitionModule (copy), CreateRouteResourceSwitchModule (copy), ResolveDataKeyModule (copy), CreateSduiPageResourceModule (copy), ResolveIsStubModule (copy), CreateFollowingResourceModule (copy), CreateEntryViewModelModule (copy), config (copy), PageResourcesModule (copy)
	local Definition = p1.definition
	local Data = p1.page.data
	local RouteParameters = p1.entry.routeParameters
	local SurfaceKey = GetSduiDefinitionModule(Definition).surfaceKey
	local ShellContext = p1.shellContext
	local RouteResourceSwitchModule = CreateRouteResourceSwitchModule({
		routeParameters = ShellContext.routeParameters,
		keyOf = function(p2)
			-- upvalues: ResolveDataKeyModule (upval), Data (copy), Definition (copy)
			return ResolveDataKeyModule(Data, p2, Definition)
		end,
		resourceFor = function(p2)
			-- upvalues: CreateSduiPageResourceModule (upval), Definition (copy), Data (copy)
			return CreateSduiPageResourceModule(Definition, Data, p2)
		end
	})
	local Tbl = RouteResourceSwitchModule(false)
	local HasResolveDataKeyModuleResult = ResolveDataKeyModule(Data, RouteParameters, Definition) ~= nil
	
	if ResolveIsStubModule(Data, RouteParameters) then
		local Copy = table.clone(Tbl)
		
		function Copy.openEntry() end
		
		Tbl = table.freeze(Copy)
		local Copy1 = table.clone(ShellContext)
		Copy1.holdReveal = nil
		Copy1.onReentered = nil
		ShellContext = Copy1
	end
	return CreateEntryViewModelModule({
		resource = if HasResolveDataKeyModuleResult then CreateFollowingResourceModule({
			current = RouteResourceSwitchModule,
			entryKey = p1.entry.key,
			entryScope = p1.entry.scope,
			shouldOpen = function(): boolean
				-- upvalues: ResolveIsStubModule (upval), Data (copy), ShellContext (ref)
				return not ResolveIsStubModule(Data, ShellContext.routeParameters(false))
			end
		}) else Tbl,
		fieldReaders = if p1.page.hasBodyReplacement == true then p1.fieldReaders else {
			content = p1.fieldReaders.content,
			declaredContent = p1.fieldReaders.declaredContent
		},
		create = function(p2)
			-- upvalues: p1 (copy), Definition (copy), Data (copy), RouteResourceSwitchModule (copy), config (upval), PageResourcesModule (upval), SurfaceKey (copy)
			local Copy = table.clone((p1.page.viewModel(p2)))
			local v1 = require(script.Parent.createSduiPageFields)({
				definition = Definition,
				data = Data,
				resource = RouteResourceSwitchModule,
				routeParameters = p2.routeParameters,
				entry = p1.entry,
				isView = p1.shellContext.isView
			}, p2)
			
			for i in config do
				if rawget(Copy, i) ~= nil then
					error(`{p1.entry.name}: the page's ViewModel declares "{i}", a field the SDUI page owns; rename it`)
				end
			end
			Copy.sduiRoot = v1.sduiRoot
			Copy.hasRoot = v1.hasRoot
			Copy.isEmpty = v1.isEmpty
			Copy.sdui = v1.sdui
			Copy.content = v1.content
			Copy.listItems = v1.listItems
			Copy.listOverscan = v1.listOverscan
			Copy.listMounts = v1.listMounts
			Copy.listSidecar = v1.listSidecar
			Copy.componentReady = v1.componentReady
			Copy.reportCommitted = v1.reportCommitted
			local RegisterResult = nil
			p1.entry.scope.effect(function(p3)
				-- upvalues: v1 (copy), RegisterResult (ref), PageResourcesModule (upval), SurfaceKey (upval), p1 (upval)
				local SduiResult = v1.sdui(p3)
				
				if RegisterResult then
					RegisterResult()
				end
				RegisterResult = PageResourcesModule.register(SduiResult.configKey, {
					surfaceKey = SurfaceKey,
					resource = SduiResult.resource,
					entryKey = p1.entry.key
				}, p1.entry.scope)
			end)
			
			return Copy
		end,
		entry = p1.entry,
		shellContext = ShellContext
	})
end
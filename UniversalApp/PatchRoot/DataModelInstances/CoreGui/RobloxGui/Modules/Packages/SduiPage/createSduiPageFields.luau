local Parent = script:FindFirstAncestor("SduiPage").Parent
local DeclaresFocusModule = require(Parent.PageRuntime.declaresFocus)
local SduiPageErrorsModule = require(script.Parent.Generated.SduiPageErrors)
local CreateSduiPageLifecycleModule = require(script.Parent.createSduiPageLifecycle)
local MirrorSessionToHostModule = require(Parent.PageRuntime.mirrorSessionToHost)
local ReadCommittingStoreModule = require(Parent.PageRuntime.readCommittingStore)
local GetSduiDefinitionModule = require(script.Parent.getSduiDefinition)
local GetSduiListAdapterModule = require(script.Parent.List.getSduiListAdapter)
local GetSduiPageAnalyticsFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiPageAnalytics
local GetSduiServiceDependenciesStoreModule = require(Parent.SduiBuilder.getSduiServiceDependenciesStore)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local CreateFeedVideoPlaybackModule = require(Parent.VideoAutoplay.createFeedVideoPlayback)
local GetSduiAppFunctionsFunction = require(Parent.SduiBuilder.SduiEnvironment).getSduiAppFunctions
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local SduiPage = require(Parent.Host.createLogger)("SduiPage")
local Frozen = table.freeze({})

return function(p1, p2)
	-- upvalues: GetSduiDefinitionModule (copy), ReadCommittingStoreModule (copy), MirrorSessionToHostModule (copy), GetInputStoreModule (copy), GetSduiAppFunctionsFunction (copy), CreateFeedVideoPlaybackModule (copy), GetSduiServiceDependenciesStoreModule (copy), SignalsModule (copy), SduiPageErrorsModule (copy), GetSduiListAdapterModule (copy), GetSduiPageAnalyticsFunction (copy), SduiPage (copy), TypedTutilsModule (copy), Frozen (copy), Parent (copy), ChildNodeFunction (copy), DeclaresFocusModule (copy), CreateSduiPageLifecycleModule (copy)
	local Definition = p1.definition
	local SduiDefinitionModule = GetSduiDefinitionModule(Definition)
	assert(SduiDefinitionModule ~= nil, "an sdui page declares sduiPage")
	local ResolveDataKeyModule = require(script.Parent.resolveDataKey)
	local ResolveRootEntryModule = require(script.Parent.resolveRootEntry)
	local BuildSduiContextModule = require(script.Parent.buildSduiContext)
	local ResolveSduiRouteIdentityModule = require(script.Parent.resolveSduiRouteIdentity)
	local RequestOptions = Definition.requestOptions
	local Session = if RequestOptions then RequestOptions.session else nil
	local MirrorToHost = if Session then Session.mirrorToHost else nil
	
	if Session and MirrorToHost then
		local config = { sessionId = nil }
		p2.whileAttached(function(p3)
			-- upvalues: Session (copy), ReadCommittingStoreModule (upval), MirrorSessionToHostModule (upval), MirrorToHost (copy), config (copy)
			local Store = Session.getStore()
			local CommittingStoreModule = if Session.commit then ReadCommittingStoreModule(Store) else nil
			MirrorSessionToHostModule(p3, Store.getSessionId, MirrorToHost, config, if CommittingStoreModule then CommittingStoreModule.getCommitted else nil)
		end)
	end
	local v1 = nil
	local VideoPlayback = SduiDefinitionModule.videoPlayback
	
	if VideoPlayback then
		local GetPreferredInputFunction = GetInputStoreModule().getPreferredInput
		local PreferredInput = GetPreferredInputFunction(false)
		local GetVideoElectionPolicyFunction = GetSduiAppFunctionsFunction().getVideoElectionPolicy
		assert(GetVideoElectionPolicyFunction ~= nil, "the app installs the video election policy for a page with videoPlayback")
		v1 = CreateFeedVideoPlaybackModule(p2, {
			detectionMethod = if PreferredInput == "Pointer" then "Hover" elseif PreferredInput == "Touch" then "Viewport" else "Selection",
			preferredInput = GetPreferredInputFunction,
			policy = GetVideoElectionPolicyFunction(),
			electionOptions = if VideoPlayback.scoreWideTilesByTopRow then { scoreWideTilesByTopRow = true } else nil
		})
	end
	local Frozen1 = table.freeze({
		key = p1.entry.key,
		name = p1.entry.name,
		scope = p1.entry.scope
	})
	local Config = nil
	
	local function sduiContextOf(Route, DataUpdatedTimestamp, DataVersion)
		-- upvalues: GetSduiServiceDependenciesStoreModule (upval), Config (ref), BuildSduiContextModule (copy), Frozen1 (copy), v1 (ref)
		local Dependencies = GetSduiServiceDependenciesStoreModule().getDependencies(Route.appPage)
		
		if Config == nil or Config.route ~= Route or Config.dataUpdatedTimestamp ~= DataUpdatedTimestamp or Config.dataVersion ~= DataVersion or Config.dependencies ~= Dependencies then
			local SduiContextModule = BuildSduiContextModule(Route, DataUpdatedTimestamp, DataVersion, Frozen1, Dependencies, v1)
			Config = {
				route = Route,
				dataUpdatedTimestamp = DataUpdatedTimestamp,
				dataVersion = DataVersion,
				dependencies = Dependencies,
				context = SduiContextModule
			}
			
			return SduiContextModule
		else
			return Config.context
		end
	end
	
	local v2 = nil
	local v3 = nil
	
	local function route(p3)
		-- upvalues: p1 (copy), v2 (ref), v3 (ref), ResolveDataKeyModule (copy), Definition (copy), ResolveSduiRouteIdentityModule (copy), SduiDefinitionModule (copy)
		local RouteParametersResult = p1.routeParameters(p3)
		
		if v2 == nil or RouteParametersResult ~= v3 then
			local Data = p1.data
			v3 = RouteParametersResult
			v2 = ResolveSduiRouteIdentityModule(SduiDefinitionModule, RouteParametersResult, (if Data and Data.dataKey then ResolveDataKeyModule(Data, RouteParametersResult, Definition) else nil) or SduiDefinitionModule.configKey)
		end
		return v2
	end
	
	local ResourceFunction = p1.resource
	
	local function _(p3)
		-- upvalues: p1 (copy), SduiDefinitionModule (copy)
		local v4 = if p1.isView then 4 else nil
		local FullPage = if SduiDefinitionModule.addSurfacingTopPadding and p3.surfacing then p3.surfacing.fullPage else nil
		local ContentTopPadding = if FullPage then FullPage.contentTopPadding else nil
		
		return if ContentTopPadding == nil or ContentTopPadding == 0 then v4 else (v4 or 0) + ContentTopPadding
	end
	
	local _ = function(p3)
		-- upvalues: ResolveRootEntryModule (copy), SduiDefinitionModule (copy), ResourceFunction (copy), route (copy)
		return ResolveRootEntryModule(SduiDefinitionModule.contentIdentifier, ResourceFunction(p3).data(p3), route(p3).configKey)
	end
	
	local IsEmpty = if p1.data then p1.data.isEmpty else nil
	local IsEmpty1 = nil
	
	local function v38(_): boolean
		return false
	end
	
	if IsEmpty then
		local Computed = SignalsModule.createComputed(function(p3): boolean
			-- upvalues: ResourceFunction (copy), route (copy), IsEmpty (copy), SduiPageErrorsModule (upval)
			local ResourceResult = ResourceFunction(p3)
			local DataResult = ResourceResult.data(p3)
			
			if DataResult == nil or ResourceResult.uiStatus(p3) ~= "Resolved" then
				return false
			end
			local ConfigKey = route(p3).configKey
			local InputData = DataResult.inputData
			local Success, Result = pcall(IsEmpty, function(p4)
				-- upvalues: InputData (copy), ConfigKey (copy), p3 (copy)
				local Input = InputData[`{ConfigKey}_{p4}`] or InputData[ConfigKey]
				
				return if Input then Input.get(p3) else nil
			end)
			
			if Success then
				return Result == true
			else
				SduiPageErrorsModule.report("emptyRuleFailed", Result, { configKey = ConfigKey })
				
				return false
			end
		end)
		IsEmpty1 = Computed
		
		v38 = function(p3)
			-- upvalues: Computed (copy)
			return Computed(p3)
		end
	end
	local Layout = Definition.layout
	local IsSurfacing: boolean = Layout ~= nil and Layout.content == "surfacing"
	local GetResult = if IsSurfacing then GetSduiListAdapterModule().get() else nil
	local HasGetResult = GetResult ~= nil
	local Scroll = if Layout == nil or Layout.contentDefault == nil then "scroll" else Layout.contentDefault
	local v4 = nil
	local PageBottomPadding = if Layout == nil or Layout.padding == nil or (Layout.padding.bottom or 0) <= 0 then nil else 0
	
	local function listSourceOf(p3)
		-- upvalues: ResolveRootEntryModule (copy), SduiDefinitionModule (copy), ResourceFunction (copy), route (copy), v38 (ref), Scroll (copy), sduiContextOf (copy), p1 (copy), PageBottomPadding (copy)
		local ResolveRootEntryModuleResult = ResolveRootEntryModule(SduiDefinitionModule.contentIdentifier, ResourceFunction(p3).data(p3), route(p3).configKey)
		
		if ResolveRootEntryModuleResult == nil or ResolveRootEntryModuleResult.config == nil or v38(p3) then
			return nil
		else
			local RouteResult = route(p3)
			local v5 = if p1.isView then 4 else nil
			local FullPage = if SduiDefinitionModule.addSurfacingTopPadding and ResolveRootEntryModuleResult.surfacing then ResolveRootEntryModuleResult.surfacing.fullPage else nil
			local ContentTopPadding = if FullPage then FullPage.contentTopPadding else nil
			
			return {
				entry = ResolveRootEntryModuleResult,
				defaultsToList = Scroll == "list",
				appPage = RouteResult.appPage,
				routeName = RouteResult.routeName,
				sduiContext = sduiContextOf(RouteResult, ResolveRootEntryModuleResult.dataUpdatedTimestamp, ResolveRootEntryModuleResult.dataVersion),
				debugName = `SduiPageWrapperEntryPoint-{RouteResult.configKey}-content`,
				configKey = RouteResult.configKey,
				localAnalyticsData = RouteResult.localAnalyticsData,
				componentType = ResolveRootEntryModuleResult.config.componentType,
				dataUpdatedTimestamp = ResolveRootEntryModuleResult.dataUpdatedTimestamp,
				scrollPerformanceIntervalName = SduiDefinitionModule.scrollPerformanceIntervalName,
				feedTopMargin = if ContentTopPadding == nil or ContentTopPadding == 0 then v5 else (v5 or 0) + ContentTopPadding,
				pageBottomPadding = PageBottomPadding
			}
		end
	end
	
	local Computed1 = if IsSurfacing and not HasGetResult then SignalsModule.createComputed(function(): string
		return "scroll"
	end) elseif IsSurfacing then SignalsModule.createComputed(function(p3): string
		-- upvalues: ResolveRootEntryModule (copy), SduiDefinitionModule (copy), ResourceFunction (copy), route (copy), v4 (ref), Scroll (copy), GetResult (copy), GetSduiPageAnalyticsFunction (upval), p1 (copy), SduiPage (upval)
		local ResolveRootEntryModuleResult = ResolveRootEntryModule(SduiDefinitionModule.contentIdentifier, ResourceFunction(p3).data(p3), route(p3).configKey)
		
		if ResolveRootEntryModuleResult == nil or ResolveRootEntryModuleResult.config == nil then
			return v4 or Scroll
		end
		local IsList: boolean = Scroll == "list" or ResolveRootEntryModuleResult.surfacing ~= nil and (ResolveRootEntryModuleResult.surfacing.fullPage ~= nil and ResolveRootEntryModuleResult.surfacing.fullPage.listContent ~= nil)
		
		if v4 == nil then
			local List: string = if IsList and GetResult.hasListContent(ResolveRootEntryModuleResult, route(p3).appPage, p3, Scroll == "list") then "list" else "scroll"
			v4 = List
			
			if List ~= Scroll then
				GetSduiPageAnalyticsFunction().sendContentSwitched(route(p3).configKey, p1.entry.name, Scroll, List)
			end
		elseif (if IsList then "list" else "scroll") ~= v4 then
			SduiPage.warning(`{route(p3).configKey}: a later response asks for different content than {v4}; the page keeps it`, { key = route(p3).configKey })
		end
		return v4
	end) else nil
	local Computed2 = SignalsModule.createComputed(function(p4)
		-- upvalues: Computed1 (copy), route (copy), ResolveRootEntryModule (copy), SduiDefinitionModule (copy), ResourceFunction (copy), v38 (ref), sduiContextOf (copy), p1 (copy), PageBottomPadding (copy)
		if Computed1 ~= nil and Computed1(p4) == "list" then
			return nil
		end
		local RouteResult = route(p4)
		local ResolveRootEntryModuleResult = ResolveRootEntryModule(SduiDefinitionModule.contentIdentifier, ResourceFunction(p4).data(p4), route(p4).configKey)
		
		if ResolveRootEntryModuleResult == nil or ResolveRootEntryModuleResult.config == nil or v38(p4) then
			return nil
		else
			local v5 = if p1.isView then 4 else nil
			local FullPage = if SduiDefinitionModule.addSurfacingTopPadding and ResolveRootEntryModuleResult.surfacing then ResolveRootEntryModuleResult.surfacing.fullPage else nil
			local ContentTopPadding = if FullPage then FullPage.contentTopPadding else nil
			
			return {
				debugName = `SduiPageWrapperEntryPoint-{RouteResult.configKey}-content`,
				config = ResolveRootEntryModuleResult.config,
				sduiContext = sduiContextOf(RouteResult, ResolveRootEntryModuleResult.dataUpdatedTimestamp, ResolveRootEntryModuleResult.dataVersion),
				localAnalyticsData = RouteResult.localAnalyticsData,
				extraLocalProps = {
					scrollPerformanceIntervalName = SduiDefinitionModule.scrollPerformanceIntervalName,
					feedTopMargin = if ContentTopPadding == nil or ContentTopPadding == 0 then v5 else (v5 or 0) + ContentTopPadding,
					pageBottomPadding = PageBottomPadding
				}
			}
		end
	end, TypedTutilsModule.shallowEqual)
	local Items = nil
	local Mounts = nil
	local Overscan = nil
	
	local function noListFocus()
		-- upvalues: Frozen (upval)
		return Frozen
	end
	
	local ConstantSourceResult = require(Parent.PageRuntime.viewModelParent).constantSource(nil)
	
	if Computed1 ~= nil and GetResult ~= nil then
		local PageRows = GetResult.buildPageRows(p2, function(p4)
			-- upvalues: Computed1 (copy), listSourceOf (copy)
			return if Computed1(p4) == "list" then listSourceOf(p4) else nil
		end)
		Items = PageRows.items
		Mounts = PageRows.mounts
		ConstantSourceResult = PageRows.sidecar
		Overscan = PageRows.overscan
		noListFocus = PageRows.focus
	end
	local ChildNodeResult = ChildNodeFunction(p2, Computed2)
	p2.defaultFocus({
		from = function(p4)
			-- upvalues: Computed1 (copy), noListFocus (ref), ChildNodeResult (copy)
			if Computed1 == nil or Computed1(p4) ~= "list" then
				local ChildNodeResultResult = ChildNodeResult(p4)
				
				return if ChildNodeResultResult == nil then {} else { { viewModel = ChildNodeResultResult } }
			else
				return noListFocus(p4)
			end
		end,
		eligible = DeclaresFocusModule
	})
	
	local function hasRoot(p4): boolean
		-- upvalues: ResolveRootEntryModule (copy), SduiDefinitionModule (copy), ResourceFunction (copy), route (copy)
		local ResolveRootEntryModuleResult = ResolveRootEntryModule(SduiDefinitionModule.contentIdentifier, ResourceFunction(p4).data(p4), route(p4).configKey)
		
		return ResolveRootEntryModuleResult ~= nil and ResolveRootEntryModuleResult.config ~= nil
	end
	
	local Computed3 = SignalsModule.createComputed(function(p4)
		-- upvalues: ResourceFunction (copy), route (copy), Definition (copy)
		return {
			resource = ResourceFunction(p4),
			configKey = route(p4).configKey,
			definition = Definition
		}
	end, TypedTutilsModule.shallowEqual)
	local SduiPageLifecycleModule = CreateSduiPageLifecycleModule({
		definition = Definition,
		data = p1.data,
		entry = p1.entry,
		routeParameters = p1.routeParameters,
		sdui = Computed3,
		hasRoot = hasRoot
	})
	
	return {
		sduiRoot = ChildNodeResult,
		hasRoot = hasRoot,
		isEmpty = IsEmpty1,
		componentReady = SduiPageLifecycleModule.componentReady,
		reportCommitted = SduiPageLifecycleModule.reportCommitted,
		content = Computed1,
		listItems = Items,
		listOverscan = Overscan,
		listMounts = Mounts,
		listSidecar = ConstantSourceResult,
		sdui = Computed3
	}
end
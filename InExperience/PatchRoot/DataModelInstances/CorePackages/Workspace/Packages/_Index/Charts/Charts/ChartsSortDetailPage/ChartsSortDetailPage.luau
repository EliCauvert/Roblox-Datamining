-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent
local _ = require(Parent.Navigation)
local ReactModule = require(Parent.React)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local CompositionTags = require(Parent.AppComposition).CompositionTags
local AppPage = RobloxAppEnumsModule.AppPage
local FFlagSduiChartsSeeAllLogExposureModule = require(Charts.Flags.FFlagSduiChartsSeeAllLogExposure)
local SduiPageEntryPoint = SduiSharedUtilitiesModule.SduiPageEntryPoint
local SduiSurfaceLoadTimeTracker = SduiSharedUtilitiesModule.SduiSurfaceLoadTimeTracker
local GetSduiClientPageScopeFunction = SduiSharedUtilitiesModule.getSduiClientPageScope
local UsePageScopeRefFunction = SduiSharedUtilitiesModule.usePageScopeRef
local ChartsConstantsModule = require(Charts.ChartsPage.ChartsConstants)
local ChartsPageScopeFieldsModule = require(Charts.ChartsPage.ChartsPageScopeFields)
local ChartsSortDetailConstantsModule = require(Charts.ChartsSortDetailPage.ChartsSortDetailConstants)
local ChartsSortDetailScopeFieldsModule = require(Charts.ChartsSortDetailPage.ChartsSortDetailScopeFields)
local FetchChartsSortDetailModule = require(Charts.ChartsSortDetailPage.fetchChartsSortDetail)
local GetChartsSortDetailPageKeyModule = require(Charts.ChartsSortDetailPage.getChartsSortDetailPageKey)
local LogChartsSeeAllExposureModule = if FFlagSduiChartsSeeAllLogExposureModule then require(Charts.ChartsSortDetailPage.logChartsSeeAllExposure) else nil

local function getFromPropsOrNavigationParams(p1, p2) --[[ Line: 39 | Recovered 2 calls inlined by the compiler ]]
	return p1[p2] or p1.navigation and p1.navigation.getParam(p2)
end

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), GetSduiClientPageScopeFunction (copy), ChartsConstantsModule (copy), ChartsPageScopeFieldsModule (copy), GetChartsSortDetailPageKeyModule (copy), UsePageScopeRefFunction (copy), ChartsSortDetailScopeFieldsModule (copy), SduiSurfaceLoadTimeTracker (copy), ChartsSortDetailConstantsModule (copy), FetchChartsSortDetailModule (copy), FFlagSduiChartsSeeAllLogExposureModule (copy), LogChartsSeeAllExposureModule (copy), SduiPageEntryPoint (copy), AppPage (copy), CompositionTags (copy), getFromPropsOrNavigationParams (copy)
	local SortId = getFromPropsOrNavigationParams(p1, "sortId")
	local ChartsSortDetailPageKeyModule = GetChartsSortDetailPageKeyModule(SortId, nil, (ReactModule.useMemo(function()
		-- upvalues: GetSduiClientPageScopeFunction (upval), ChartsConstantsModule (upval), ChartsPageScopeFieldsModule (upval)
		return GetSduiClientPageScopeFunction(ChartsConstantsModule.ConfigKey).get(ChartsPageScopeFieldsModule.FilterSelections)
	end, {})))
	local PageTimer = getFromPropsOrNavigationParams(p1, "pageTimer")
	UsePageScopeRefFunction(ChartsSortDetailPageKeyModule)
	ReactModule.useMemo(function()
		-- upvalues: GetSduiClientPageScopeFunction (upval), ChartsSortDetailPageKeyModule (copy), ChartsSortDetailScopeFieldsModule (upval), SortId (copy)
		GetSduiClientPageScopeFunction(ChartsSortDetailPageKeyModule).set(ChartsSortDetailScopeFieldsModule.SelectedSortId, SortId)
	end, { ChartsSortDetailPageKeyModule, SortId })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: PageTimer (copy), SduiSurfaceLoadTimeTracker (upval), ChartsSortDetailPageKeyModule (copy), ChartsSortDetailConstantsModule (upval), GetSduiClientPageScopeFunction (upval)
		local PageTimer1 = PageTimer or SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(ChartsSortDetailPageKeyModule, {
			eventName = ChartsSortDetailConstantsModule.SurfaceLoadTimeEventName,
			metadata = { page = "mount" }
		})
		GetSduiClientPageScopeFunction(ChartsSortDetailPageKeyModule).set(SduiSurfaceLoadTimeTracker.SURFACE_LOAD_TIME_PAGE_SCOPE_KEY, PageTimer1)
		
		return PageTimer1
	end, { ChartsSortDetailPageKeyModule, PageTimer })
	ReactModule.useEffect(function()
		-- upvalues: SortId (copy), FetchChartsSortDetailModule (upval), UseMemoResult (copy)
		if SortId then
			FetchChartsSortDetailModule(SortId, UseMemoResult)
		end
	end, { SortId, UseMemoResult })
	
	if FFlagSduiChartsSeeAllLogExposureModule then
		ReactModule.useEffect(function()
			-- upvalues: SortId (copy), LogChartsSeeAllExposureModule (upval)
			if SortId then
				LogChartsSeeAllExposureModule()
			end
		end, {})
	end
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: SortId (copy), SduiSurfaceLoadTimeTracker (upval), ChartsSortDetailPageKeyModule (copy), ChartsSortDetailConstantsModule (upval), FetchChartsSortDetailModule (upval)
		if SortId then
			local LoadTimerWithSurfaceLoadTime = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(ChartsSortDetailPageKeyModule, {
				eventName = ChartsSortDetailConstantsModule.SurfaceLoadTimeEventName,
				metadata = { page = "refresh" }
			})
			LoadTimerWithSurfaceLoadTime.start("refresh")
			FetchChartsSortDetailModule(SortId, LoadTimerWithSurfaceLoadTime)
		end
	end, { SortId, ChartsSortDetailPageKeyModule })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return if p1.pageContext then { pageContext = p1.pageContext } else nil
	end, { p1.pageContext })
	
	if SortId == nil then
		return nil
	else
		return ReactModule.createElement(SduiPageEntryPoint, {
			includeNavigationHeaderBar = false,
			appPage = p1.pageContext or AppPage.Games,
			routeName = AppPage.GamesList,
			configKey = ChartsSortDetailPageKeyModule,
			pageTimer = UseMemoResult,
			refresh = UseResult,
			contentTag = CompositionTags.ContentRegion.Body,
			stickyContentTag = CompositionTags.ContentRegion.Header,
			additionalAnalyticsData = UseMemoResult1,
			pageTopPadding = p1.pageTopPadding,
			backgroundStyle = p1.backgroundStyle,
			feedBackgroundStyle = p1.backgroundStyle
		})
	end
end)
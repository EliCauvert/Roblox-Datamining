-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilitiesModule.SduiResponseType
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local GetSduiTemplateStoreFunction = SduiSharedUtilitiesModule.getSduiTemplateStore
local GetSduiClientPageScopeFunction = SduiSharedUtilitiesModule.getSduiClientPageScope
local SduiApiStorePostConfigContentType = SduiSharedUtilitiesModule.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilitiesModule.SduiCapabilities
local ChartsConstantsModule = require(Charts.ChartsPage.ChartsConstants)
local ChartsPageScopeFieldsModule = require(Charts.ChartsPage.ChartsPageScopeFields)
local ChartsPageSessionModule = require(Charts.ChartsPage.ChartsPageSession)
local ChartsSortDetailScopeFieldsModule = require(Charts.ChartsSortDetailPage.ChartsSortDetailScopeFields)
local GetChartsSortDetailPostUrlModule = require(Charts.ChartsSortDetailPage.getChartsSortDetailPostUrl)
local GetChartsSortDetailPageKeyModule = require(Charts.ChartsSortDetailPage.getChartsSortDetailPageKey)
local BuildChartsSortDetailRequestModule = require(Charts.ChartsSortDetailPage.buildChartsSortDetailRequest)
local FFlagSduiChartsSortDetailGenreFilter = require(Parent.SharedFlags).FFlagSduiChartsSortDetailGenreFilter

local function getInheritedFilterSelections()
	-- upvalues: GetSduiClientPageScopeFunction (copy), ChartsConstantsModule (copy), ChartsPageScopeFieldsModule (copy)
	return GetSduiClientPageScopeFunction(ChartsConstantsModule.ConfigKey).get(ChartsPageScopeFieldsModule.FilterSelections)
end

local function extractNextContentPageToken(p1) --[[ Line: 34 | Recovered 2 calls inlined by the compiler ]]
	local NextContentPageToken = p1 and p1.next_content_page_token
	
	return if NextContentPageToken and NextContentPageToken ~= "" then NextContentPageToken else nil
end

local function getGenreForRequest(p1)
	-- upvalues: GetSduiClientPageScopeFunction (copy), ChartsSortDetailScopeFieldsModule (copy)
	local SduiClientPageScope = GetSduiClientPageScopeFunction(p1)
	local GetResult = SduiClientPageScope.get(ChartsSortDetailScopeFieldsModule.DesiredGenre)
	local GetResult1 = SduiClientPageScope.get(ChartsSortDetailScopeFieldsModule.SafeGenre)
	local IsNotGetResultMatch: boolean = typeof(GetResult) == "string" and GetResult ~= ""
	local IsNotGetResultMatch1: boolean = typeof(GetResult1) == "string" and GetResult1 ~= ""
	
	return if IsNotGetResultMatch and GetResult ~= GetResult1 then GetResult elseif IsNotGetResultMatch1 then GetResult1 else nil
end

local function getFilterSelectionsWithGenre(ConfigKey)
	-- upvalues: GetSduiClientPageScopeFunction (copy), ChartsConstantsModule (copy), ChartsPageScopeFieldsModule (copy), getGenreForRequest (copy)
	local GetResult = GetSduiClientPageScopeFunction(ChartsConstantsModule.ConfigKey).get(ChartsPageScopeFieldsModule.FilterSelections)
	local GenreForRequest = getGenreForRequest(ConfigKey)
	
	if GenreForRequest == nil then
		return GetResult
	else
		local Copy = if GetResult then table.clone(GetResult) else {}
		Copy.selectedGenre = GenreForRequest
		
		return Copy
	end
end

local function resetStickyGenreIfStale(ConfigKey) --[[ Line: 81 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetSduiApiStoreFunction (copy), GetSduiClientPageScopeFunction (copy), ChartsSortDetailScopeFieldsModule (copy)
	local _, Data2 = GetSduiApiStoreFunction().getData(ConfigKey)
	
	if Data2 then
		local SduiClientPageScope = GetSduiClientPageScopeFunction(ConfigKey)
		SduiClientPageScope.set(ChartsSortDetailScopeFieldsModule.DesiredGenre, nil)
		SduiClientPageScope.set(ChartsSortDetailScopeFieldsModule.SafeGenre, nil)
	end
end

return function(SortId, LoadTimer)
	-- upvalues: GetSduiClientPageScopeFunction (copy), ChartsConstantsModule (copy), ChartsPageScopeFieldsModule (copy), GetChartsSortDetailPageKeyModule (copy), FFlagSduiChartsSortDetailGenreFilter (copy), GetSduiApiStoreFunction (copy), ChartsSortDetailScopeFieldsModule (copy), GetChartsSortDetailPostUrlModule (copy), Parent (copy), SduiCapabilities (copy), BuildChartsSortDetailRequestModule (copy), ChartsPageSessionModule (copy), getFilterSelectionsWithGenre (copy), GetSduiTemplateStoreFunction (copy), SduiResponseType (copy), SduiApiStorePostConfigContentType (copy), resetStickyGenreIfStale (copy), extractNextContentPageToken (copy)
	local ChartsSortDetailPageKeyModule = GetChartsSortDetailPageKeyModule(SortId, nil, (GetSduiClientPageScopeFunction(ChartsConstantsModule.ConfigKey).get(ChartsPageScopeFieldsModule.FilterSelections)))
	
	if FFlagSduiChartsSortDetailGenreFilter then
		resetStickyGenreIfStale(ChartsSortDetailPageKeyModule)
	end
	local ChartsSortDetailPostUrlModule = GetChartsSortDetailPostUrlModule()
	local ChartsPage = require(Parent.ServiceContractsProto).apppageplatform.charts.charts_page
	local ClientCapabilities = SduiCapabilities.buildClientCapabilities()
	
	local function buildBody(ContentPageToken)
		-- upvalues: BuildChartsSortDetailRequestModule (upval), ChartsPage (copy), SortId (copy), ChartsPageSessionModule (upval), FFlagSduiChartsSortDetailGenreFilter (upval), getFilterSelectionsWithGenre (upval), ChartsSortDetailPageKeyModule (copy), GetSduiClientPageScopeFunction (upval), ChartsConstantsModule (upval), ChartsPageScopeFieldsModule (upval), GetSduiTemplateStoreFunction (upval), ClientCapabilities (copy)
		return BuildChartsSortDetailRequestModule(ChartsPage, {
			sortId = SortId,
			contentPageToken = ContentPageToken,
			sessionId = ChartsPageSessionModule:Get(),
			filterSelections = if FFlagSduiChartsSortDetailGenreFilter then getFilterSelectionsWithGenre(ChartsSortDetailPageKeyModule) else GetSduiClientPageScopeFunction(ChartsConstantsModule.ConfigKey).get(ChartsPageScopeFieldsModule.FilterSelections),
			cachedRobloxComponentToTemplateId = GetSduiTemplateStoreFunction().getCachedRobloxComponentToTemplateId("ChartsSortDetail"),
			clientCapabilities = ClientCapabilities
		})
	end
	
	GetSduiApiStoreFunction().fetchIfNeeded({
		surfaceKey = "ChartsSortDetail",
		enableTemplateCache = true,
		responseType = SduiResponseType.Protobuf,
		url = ChartsSortDetailPostUrlModule,
		configKey = ChartsSortDetailPageKeyModule,
		loadTimer = LoadTimer,
		apiProto = ChartsPage.GetChartsSortDetailResponse,
		postConfig = {
			contentType = SduiApiStorePostConfigContentType.Proto,
			protoMessage = ChartsPage.GetChartsSortDetailRequest,
			body = buildBody(nil)
		},
		buildNextPageUrl = function(p1)
			-- upvalues: ChartsSortDetailPostUrlModule (copy), extractNextContentPageToken (upval)
			local ExtractNextContentPageTokenResult = extractNextContentPageToken(p1)
			
			return if ExtractNextContentPageTokenResult then ChartsSortDetailPostUrlModule else nil
		end,
		buildNextPagePostBody = function(p1)
			-- upvalues: buildBody (copy), extractNextContentPageToken (upval)
			local ExtractNextContentPageTokenResult = extractNextContentPageToken(p1)
			
			if ExtractNextContentPageTokenResult then
				return buildBody(ExtractNextContentPageTokenResult)
			else
				return nil
			end
		end,
		buildRefreshUrl = function()
			-- upvalues: ChartsSortDetailPostUrlModule (copy)
			return ChartsSortDetailPostUrlModule
		end,
		buildRefreshPostBody = function()
			-- upvalues: buildBody (copy)
			return buildBody(nil)
		end
	})
	
	return ChartsSortDetailPageKeyModule
end
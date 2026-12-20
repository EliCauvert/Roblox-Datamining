local ChartsSortDetail = script:FindFirstAncestor("ChartsSortDetail")
local Parent = ChartsSortDetail.Parent
local ChartsScopeFieldsModule = require(Parent.DiscoverySdui.Charts.chartsScopeFields)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local GetSduiDefinitionModule = require(Parent.SduiPage.getSduiDefinition)
local HostScopeModule = require(Parent.Host.HostScope)
local ChartsSortDetailDefinitionModule = require(ChartsSortDetail.Generated.ChartsSortDetailDefinition)
local ChartsSortDetailExperimentsModule = require(ChartsSortDetail.Generated.ChartsSortDetailExperiments)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local GetChartsSortDetailPageKeyModule = require(script.Parent.getChartsSortDetailPageKey)
local SortDetailDeclaresInheritsScopeFrom = assert(assert(GetSduiDefinitionModule(ChartsSortDetailDefinitionModule), "sort detail declares sduiPage").inheritedScopeKey, "sort detail declares inheritsScopeFrom")
local ChartsSortDetailKeysByRouteParameters = HostScopeModule.declare("ChartsSortDetail.keysByRouteParameters", function()
	return (setmetatable({}, { __mode = "k" }))
end)

local function getGenreForRequest(p1)
	-- upvalues: GetSduiClientPageScopeModule (copy), ChartsScopeFieldsModule (copy)
	local SduiClientPageScopeModule = GetSduiClientPageScopeModule(p1)
	local GetResult = SduiClientPageScopeModule.get(ChartsScopeFieldsModule.DesiredGenre)
	local GetResult1 = SduiClientPageScopeModule.get(ChartsScopeFieldsModule.SafeGenre)
	local IsNotGetResultMatch: boolean = typeof(GetResult) == "string" and GetResult ~= ""
	local IsNotGetResultMatch1: boolean = typeof(GetResult1) == "string" and GetResult1 ~= ""
	
	return if IsNotGetResultMatch and GetResult ~= GetResult1 then GetResult elseif IsNotGetResultMatch1 then GetResult1 else nil
end

return {
	dataKey = function(Key)
		-- upvalues: ChartsSortDetailKeysByRouteParameters (copy), GetSduiClientPageScopeModule (copy), SortDetailDeclaresInheritsScopeFrom (copy), ChartsScopeFieldsModule (copy), GetChartsSortDetailPageKeyModule (copy)
		local GetResult = ChartsSortDetailKeysByRouteParameters.get()
		local GetResultEntry = GetResult[Key]
		
		if GetResultEntry == nil then
			GetResultEntry = GetChartsSortDetailPageKeyModule(Key.sortId, nil, (GetSduiClientPageScopeModule(SortDetailDeclaresInheritsScopeFrom).get(ChartsScopeFieldsModule.FilterSelections)))
			GetResult[Key] = GetResultEntry
		end
		return GetResultEntry
	end,
	createEntryViewModel = function(p1, Callback)
		-- upvalues: HostFlagsModule (copy), ChartsSortDetailExperimentsModule (copy)
		if HostFlagsModule().FFlagSduiChartsSeeAllLogExposure then
			ChartsSortDetailExperimentsModule.ChartsSeeAll.logExposure()
		end
		return Callback(p1)
	end,
	isStub = function(p1): boolean
		return p1.sortKind == "home"
	end,
	requestFields = function(Key, p1)
		-- upvalues: ChartsSortDetailKeysByRouteParameters (copy), GetSduiClientPageScopeModule (copy), SortDetailDeclaresInheritsScopeFrom (copy), ChartsScopeFieldsModule (copy), GetChartsSortDetailPageKeyModule (copy), getGenreForRequest (copy)
		local GetResult = ChartsSortDetailKeysByRouteParameters.get()
		local GetResultEntry = GetResult[Key]
		
		if GetResultEntry == nil then
			GetResultEntry = GetChartsSortDetailPageKeyModule(Key.sortId, nil, (GetSduiClientPageScopeModule(SortDetailDeclaresInheritsScopeFrom).get(ChartsScopeFieldsModule.FilterSelections)))
			GetResult[Key] = GetResultEntry
		end
		if not p1 or not p1.refresh and not p1.nextPage then
			local SduiClientPageScopeModule = GetSduiClientPageScopeModule(GetResultEntry)
			SduiClientPageScopeModule.set(ChartsScopeFieldsModule.DesiredGenre, nil)
			SduiClientPageScopeModule.set(ChartsScopeFieldsModule.SafeGenre, nil)
		end
		return { selected_genre = getGenreForRequest(GetResultEntry) }
	end
}
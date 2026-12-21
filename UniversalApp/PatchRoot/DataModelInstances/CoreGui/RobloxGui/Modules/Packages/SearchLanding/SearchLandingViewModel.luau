local SearchLanding = script:FindFirstAncestor("SearchLanding")
local Parent = SearchLanding.Parent
local HeaderBarHeightModule = require(Parent.FoundationChrome.headerBarHeight)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetStoreModule = require(Parent.DesignTokens.getStore)
local OpenSearchResultsWithQueryParametersModule = require(Parent.SearchAutocomplete.openSearchResultsWithQueryParameters)
local CreateAutocompleteFetchMemoryModule = require(Parent.SearchAutocomplete.createAutocompleteFetchMemory)
local SearchAutocompleteModule = require(Parent.SearchAutocomplete.Components.SearchAutocomplete)
local ConnectSearchConfirmHostModule = require(Parent.SearchAutocomplete.connectSearchConfirmHost)
local SubmitSearchModule = require(Parent.SearchResults.submitSearch)
local StartAutocompleteFetchModule = require(Parent.SearchAutocomplete.startAutocompleteFetch)
local SearchQueryStateStoreModule = require(Parent.SearchHeaderWidget.Generated.StateStores.SearchQueryStateStore)
local LogCancelModule = require(Parent.SearchHeaderWidget.logCancel)
local GetSquadsFacadeModule = require(Parent.Squads.getSquadsFacade)
local LandingRequestModule = require(SearchLanding.landingRequest)
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), GetStoreModule (copy), LogCancelModule (copy), GetSquadsFacadeModule (copy), LandingRequestModule (copy), CreateAutocompleteFetchMemoryModule (copy), OpenSearchResultsWithQueryParametersModule (copy), StartAutocompleteFetchModule (copy), SubmitSearchModule (copy), ConnectSearchConfirmHostModule (copy), SignalsModule (copy), HeaderBarHeightModule (copy), SearchAutocompleteModule (copy), SearchQueryStateStoreModule (copy)
	local DisplayStore = GetRuntimeHostFunction().getDisplayStore()
	local StoreModule = GetStoreModule()
	local Page = p1.page
	p1.setBackHandler(function(): boolean
		-- upvalues: LogCancelModule (upval)
		LogCancelModule()
		
		return false
	end)
	local SquadsFacadeModule = GetSquadsFacadeModule()
	local GetResult = LandingRequestModule.get()
	local AutocompleteFetchMemoryModule = CreateAutocompleteFetchMemoryModule()
	local SearchType = p1.routeParameters(false).searchType
	local SearchType1 = if type(SearchType) == "string" and SearchType ~= "" then SearchType else "Games"
	local IsOmniSearchType = OpenSearchResultsWithQueryParametersModule.isOmniSearchType(SearchType1)
	p1.whileAttached(function(p2)
		-- upvalues: IsOmniSearchType (copy), StartAutocompleteFetchModule (upval), SearchType1 (copy), AutocompleteFetchMemoryModule (copy), GetRuntimeHostFunction (upval), SubmitSearchModule (upval), ConnectSearchConfirmHostModule (upval), GetResult (copy), SquadsFacadeModule (copy), p1 (copy)
		if IsOmniSearchType then
			StartAutocompleteFetchModule(p2, SearchType1, AutocompleteFetchMemoryModule)
		end
		p2.onDispose(ConnectSearchConfirmHostModule(function(p3, p4, p5, p6)
			-- upvalues: GetRuntimeHostFunction (upval), SubmitSearchModule (upval), SearchType1 (upval)
			GetRuntimeHostFunction().navigation.goBack()
			local v1: boolean = p4 == "" or p5 ~= nil and p5 ~= ""
			SubmitSearchModule(p3, if v1 then SearchType1 else p4, p5, p6)
		end))
		p2.effect(function(p3)
			-- upvalues: GetResult (upval), SquadsFacadeModule (upval), p1 (upval)
			local AppliedPartyIdResult = GetResult.appliedPartyId(p3)
			
			if AppliedPartyIdResult ~= nil and AppliedPartyIdResult ~= (SquadsFacadeModule.getPartyId(p3) or "") then
				p1.resource.refresh({ cause = "store" })
			end
		end)
	end)
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: Page (copy), HeaderBarHeightModule (upval), DisplayStore (copy), StoreModule (copy)
		local NewContentWidthResult = if Page then Page.contentWidth(p2) + Page.canvasPadding(p2) else 0
		
		return HeaderBarHeightModule(if NewContentWidthResult > 0 then NewContentWidthResult else DisplayStore.getViewportSize(p2).X, StoreModule.getTokens(p2))
	end)
	local OptionalChild = p1.createOptionalChild(SearchAutocompleteModule.definition, SignalsModule.createComputed(function(p2)
		-- upvalues: SearchQueryStateStoreModule (upval), Page (copy), IsOmniSearchType (copy), p1 (copy), Computed (copy)
		local GetResult = SearchQueryStateStoreModule.get()
		
		if Page == nil or not GetResult.getHasText(p2) or not IsOmniSearchType then
			return nil
		else
			local Prefix = GetResult.getPrefix(p2)
			local ContentHeightResult = Page.contentHeight(p2)
			local IsSpotlightContained = p1.presentation(p2) == "spotlightContained"
			
			return {
				prefix = Prefix,
				maxHeight = if IsSpotlightContained then ContentHeightResult else math.max(0, ContentHeightResult - Computed(p2))
			}
		end
	end))
	
	return {
		headerHeight = Computed,
		isSpotlightContained = function(p2): boolean
			-- upvalues: p1 (copy)
			return p1.presentation(p2) == "spotlightContained"
		end,
		autocomplete = OptionalChild,
		replacesBody = function(p2): boolean
			-- upvalues: OptionalChild (copy)
			return OptionalChild(p2) ~= nil
		end,
		onCancel = function()
			-- upvalues: LogCancelModule (upval), GetRuntimeHostFunction (upval)
			LogCancelModule()
			GetRuntimeHostFunction().navigation.goBack()
		end
	}
end
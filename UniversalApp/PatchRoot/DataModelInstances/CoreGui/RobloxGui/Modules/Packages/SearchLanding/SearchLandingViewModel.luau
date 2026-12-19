local SearchLanding = script:FindFirstAncestor("SearchLanding")
local Parent = SearchLanding.Parent
local HeaderBarHeightModule = require(Parent.FoundationChrome.headerBarHeight)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetStoreModule = require(Parent.DesignTokens.getStore)
local CreateAutocompleteFetchMemoryModule = require(Parent.SearchAutocomplete.createAutocompleteFetchMemory)
local StartAutocompleteFetchModule = require(Parent.SearchAutocomplete.startAutocompleteFetch)
local LogCancelModule = require(Parent.SearchHeaderWidget.logCancel)
local GetSquadsFacadeModule = require(Parent.Squads.getSquadsFacade)
local LandingRequestModule = require(SearchLanding.landingRequest)
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), GetStoreModule (copy), LogCancelModule (copy), GetSquadsFacadeModule (copy), LandingRequestModule (copy), CreateAutocompleteFetchMemoryModule (copy), StartAutocompleteFetchModule (copy), SignalsModule (copy), HeaderBarHeightModule (copy)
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
	p1.whileAttached(function(p2)
		-- upvalues: StartAutocompleteFetchModule (upval), p1 (copy), AutocompleteFetchMemoryModule (copy), GetResult (copy), SquadsFacadeModule (copy)
		StartAutocompleteFetchModule(p2, p1.routeParameters(false).searchType or "Games", AutocompleteFetchMemoryModule)
		p2.effect(function(p3)
			-- upvalues: GetResult (upval), SquadsFacadeModule (upval), p1 (upval)
			local AppliedPartyIdResult = GetResult.appliedPartyId(p3)
			
			if AppliedPartyIdResult ~= nil and AppliedPartyIdResult ~= (SquadsFacadeModule.getPartyId(p3) or "") then
				p1.resource.refresh({ cause = "store" })
			end
		end)
	end)
	
	return {
		headerHeight = SignalsModule.createComputed(function(p2)
			-- upvalues: Page (copy), HeaderBarHeightModule (upval), DisplayStore (copy), StoreModule (copy)
			local NewContentWidthResult = if Page then Page.contentWidth(p2) + Page.canvasPadding(p2) else 0
			
			return HeaderBarHeightModule(if NewContentWidthResult > 0 then NewContentWidthResult else DisplayStore.getViewportSize(p2).X, StoreModule.getTokens(p2))
		end),
		isSpotlightContained = function(p2): boolean
			-- upvalues: p1 (copy)
			return p1.presentation(p2) == "spotlightContained"
		end,
		onCancel = function()
			-- upvalues: LogCancelModule (upval), GetRuntimeHostFunction (upval)
			LogCancelModule()
			GetRuntimeHostFunction().navigation.goBack()
		end
	}
end
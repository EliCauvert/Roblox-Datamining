local SearchLanding = script:FindFirstAncestor("SearchLanding")
local Parent = SearchLanding.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateScopeModule = require(Parent.PageRuntime.createScope)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SearchLandingPageExtensionsModule = require(SearchLanding.SearchLandingPageExtensions)
local SearchLandingViewModelModule = require(SearchLanding.SearchLandingViewModel)
local PartyStateStoreModule = require(Parent.Squads.Generated.StateStores.PartyStateStore)
local LatestSearchConfirmHostModule = require(Parent.SearchAutocomplete.latestSearchConfirmHost)
local SearchQueryStateStoreModule = require(Parent.SearchHeaderWidget.Generated.StateStores.SearchQueryStateStore)
local SignalsModule = require(Parent.Signals)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEach)

local function party(SquadId)
	return {
		initiatorId = 1,
		createdAtTime = "2024-01-01T00:00:00Z",
		updatedAtTime = "2024-01-01T00:00:10Z",
		parentChannelId = "channel-1",
		squadId = SquadId,
		members = { { userId = 1 } },
		invitees = {}
	}
end

local function mountViewModel(p1, SearchType)
	-- upvalues: SignalsModule (copy), CreateScopeModule (copy), SearchLandingPageExtensionsModule (copy), SearchLandingViewModelModule (copy)
	local Sent = {}
	local Signal, Signal2 = SignalsModule.createSignal(600)
	local config = { holdSends = false, inFlight = false }
	local v1 = nil
	local ScopeModule, ScopeModule2 = CreateScopeModule()
	
	local function land()
		-- upvalues: config (copy), SearchLandingPageExtensionsModule (upval)
		config.inFlight = false
		SearchLandingPageExtensionsModule.beforePageBuild({ sorts = {} }, {}, false)
	end
	
	local function send()
		-- upvalues: config (copy), Sent (copy), SearchLandingPageExtensionsModule (upval), land (copy)
		if config.inFlight then return end
		config.inFlight = true
		table.insert(Sent, SearchLandingPageExtensionsModule.requestFields({}, nil).surface or "solo")
		
		if not config.holdSends then
			land()
		end
	end
	
	return {
		sent = Sent,
		dispose = ScopeModule2,
		attach = function()
			-- upvalues: CreateScopeModule (upval), v1 (ref)
			local ScopeModule, ScopeModule2 = CreateScopeModule()
			assert(v1, "whileAttached registered")(ScopeModule)
			
			return ScopeModule2
		end,
		load = send,
		hold = function()
			-- upvalues: config (copy)
			config.holdSends = true
		end,
		land = function()
			-- upvalues: config (copy), land (copy)
			config.holdSends = false
			land()
		end,
		viewModel = SearchLandingViewModelModule({
			page = {
				contentHeight = Signal,
				contentWidth = SignalsModule.createSignal(400),
				canvasPadding = SignalsModule.createSignal(0)
			},
			createOptionalChild = function(_, Callback)
				-- upvalues: SignalsModule (upval)
				return SignalsModule.createComputed(function(p2)
					-- upvalues: Callback (copy)
					return Callback(p2)
				end)
			end,
			resource = {
				refresh = function(_)
					-- upvalues: send (copy)
					send()
					
					return {
						andThen = function(_, Callback: () -> ())
							Callback()
						end
					}
				end
			},
			setBackHandler = function() end,
			routeParameters = function()
				-- upvalues: SearchType (copy)
				return { searchType = SearchType }
			end,
			presentation = function()
				-- upvalues: p1 (copy)
				return p1 or "fullScreen"
			end,
			scope = ScopeModule,
			whileAttached = function(p2)
				-- upvalues: v1 (ref)
				v1 = p2
			end
		}),
		setContentHeight = Signal2
	}
end

DescribeFunction("Search landing squad refetch", function()
	-- upvalues: ItFunction (copy), Callback (copy), mountViewModel (copy), PartyStateStoreModule (copy), party (copy), ExpectFunction (copy)
	ItFunction("SHOULD send the party surface after the user joins a squad and the solo surface after they leave", function()
		-- upvalues: Callback (upval), mountViewModel (upval), PartyStateStoreModule (upval), party (upval), ExpectFunction (upval)
		Callback()
		local MountViewModelResult = mountViewModel()
		MountViewModelResult.load()
		local AttachResult: () -> () = MountViewModelResult.attach()
		PartyStateStoreModule.get().applyParty((party("11111111-2222-3333-4444-555555555555")))
		PartyStateStoreModule.get().clearParty()
		ExpectFunction(MountViewModelResult.sent).toEqual({ "solo", "party", "solo" })
		AttachResult()
		MountViewModelResult.dispose()
	end)
	ItFunction("SHOULD send again for a squad the user joined while the landing was closed, when it opens again", function()
		-- upvalues: Callback (upval), mountViewModel (upval), PartyStateStoreModule (upval), party (upval), ExpectFunction (upval)
		Callback()
		local MountViewModelResult = mountViewModel()
		MountViewModelResult.load()
		MountViewModelResult.attach()()
		MountViewModelResult.dispose()
		PartyStateStoreModule.get().applyParty((party("11111111-2222-3333-4444-555555555555")))
		local MountViewModelResult1 = mountViewModel()
		local AttachResult: () -> () = MountViewModelResult1.attach()
		ExpectFunction(MountViewModelResult1.sent).toEqual({ "party" })
		AttachResult()
		MountViewModelResult1.dispose()
	end)
	ItFunction("SHOULD send again for the current squad when it changed during a send that the refresh joined", function()
		-- upvalues: Callback (upval), mountViewModel (upval), PartyStateStoreModule (upval), party (upval), ExpectFunction (upval)
		Callback()
		local MountViewModelResult = mountViewModel()
		MountViewModelResult.hold()
		MountViewModelResult.load()
		local AttachResult: () -> () = MountViewModelResult.attach()
		PartyStateStoreModule.get().applyParty((party("11111111-2222-3333-4444-555555555555")))
		ExpectFunction(MountViewModelResult.sent).toEqual({ "solo" })
		MountViewModelResult.land()
		ExpectFunction(MountViewModelResult.sent).toEqual({ "solo", "party" })
		AttachResult()
		MountViewModelResult.dispose()
	end)
end)
DescribeFunction("Search landing autocomplete switch", function()
	-- upvalues: ItFunction (copy), Callback (copy), mountViewModel (copy), ExpectFunction (copy), SearchQueryStateStoreModule (copy), LatestSearchConfirmHostModule (copy)
	ItFunction("SHOULD draw the suggestions in place of the landing while the field has text, sized to the page's height", function()
		-- upvalues: Callback (upval), mountViewModel (upval), ExpectFunction (upval), SearchQueryStateStoreModule (upval)
		Callback()
		local MountViewModelResult = mountViewModel()
		local AttachResult: () -> () = MountViewModelResult.attach()
		local ViewModel = MountViewModelResult.viewModel
		ExpectFunction(ViewModel.replacesBody(false)).toBe(false)
		ExpectFunction(ViewModel.autocomplete(false)).toBeNil()
		SearchQueryStateStoreModule.get().setHasText(true)
		SearchQueryStateStoreModule.get().setPrefix("ro")
		ExpectFunction(ViewModel.replacesBody(false)).toBe(true)
		local HeaderHeightResult: number = ViewModel.headerHeight(false)
		ExpectFunction(ViewModel.autocomplete(false)).toEqual({ prefix = "ro", maxHeight = 600 - HeaderHeightResult })
		MountViewModelResult.setContentHeight(450)
		ExpectFunction(ViewModel.autocomplete(false)).toEqual({ prefix = "ro", maxHeight = 450 - HeaderHeightResult })
		SearchQueryStateStoreModule.get().setPrefix("")
		SearchQueryStateStoreModule.get().setHasText(false)
		ExpectFunction(ViewModel.replacesBody(false)).toBe(false)
		AttachResult()
		MountViewModelResult.dispose()
	end)
	ItFunction("SHOULD size the suggestions to the whole page body in the contained card (its field is outside the page)", function()
		-- upvalues: Callback (upval), mountViewModel (upval), SearchQueryStateStoreModule (upval), ExpectFunction (upval)
		Callback()
		local SpotlightContained = mountViewModel("spotlightContained")
		local AttachResult: () -> () = SpotlightContained.attach()
		SearchQueryStateStoreModule.get().setHasText(true)
		SearchQueryStateStoreModule.get().setPrefix("ro")
		ExpectFunction(SpotlightContained.viewModel.autocomplete(false)).toEqual({ prefix = "ro", maxHeight = 600 })
		AttachResult()
		SpotlightContained.dispose()
	end)
	ItFunction("SHOULD replace the landing for raw text that normalizes to no prefix", function()
		-- upvalues: Callback (upval), mountViewModel (upval), SearchQueryStateStoreModule (upval), ExpectFunction (upval)
		Callback()
		local MountViewModelResult = mountViewModel()
		local AttachResult: () -> () = MountViewModelResult.attach()
		SearchQueryStateStoreModule.get().setHasText(true)
		ExpectFunction(MountViewModelResult.viewModel.replacesBody(false)).toBe(true)
		ExpectFunction(MountViewModelResult.viewModel.autocomplete(false)).toEqual({
			prefix = "",
			maxHeight = 600 - MountViewModelResult.viewModel.headerHeight(false)
		})
		SearchQueryStateStoreModule.get().setHasText(false)
		ExpectFunction(MountViewModelResult.viewModel.replacesBody(false)).toBe(false)
		AttachResult()
		MountViewModelResult.dispose()
	end)
	ItFunction("SHOULD keep the landing WHEN the route's searchType is not an omni-search type", function()
		-- upvalues: Callback (upval), mountViewModel (upval), SearchQueryStateStoreModule (upval), ExpectFunction (upval)
		Callback()
		local Catalog = mountViewModel(nil, "Catalog")
		local AttachResult: () -> () = Catalog.attach()
		SearchQueryStateStoreModule.get().setHasText(true)
		SearchQueryStateStoreModule.get().setPrefix("ro")
		ExpectFunction(Catalog.viewModel.replacesBody(false)).toBe(false)
		ExpectFunction(Catalog.viewModel.autocomplete(false)).toBeNil()
		AttachResult()
		Catalog.dispose()
	end)
	
	local function requestsAfterFocus(SearchType): number
		-- upvalues: Callback (upval), mountViewModel (upval), SearchQueryStateStoreModule (upval)
		local CallbackResult = Callback()
		local MountViewModelResult = mountViewModel(nil, SearchType)
		local AttachResult: () -> () = MountViewModelResult.attach()
		SearchQueryStateStoreModule.get().setFocusCount(1)
		CallbackResult.advance(1)
		local Count = 0
		
		for _, call in CallbackResult.calls do
			if call.hostInterface == "transport" then
				Count += 1
			end
		end
		CallbackResult.takeReportedErrors()
		AttachResult()
		MountViewModelResult.dispose()
		
		return Count
	end
	
	ItFunction("SHOULD fetch no suggestions WHEN the route's searchType is not an omni-search type", function()
		-- upvalues: ExpectFunction (upval), requestsAfterFocus (copy)
		ExpectFunction((requestsAfterFocus("Games"))).toBeGreaterThan(0)
		ExpectFunction((requestsAfterFocus("Catalog"))).toBe(0)
	end)
	ItFunction("SHOULD treat an empty searchType as the default WHEN deciding to draw suggestions", function()
		-- upvalues: Callback (upval), mountViewModel (upval), SearchQueryStateStoreModule (upval), ExpectFunction (upval)
		Callback()
		local MountViewModelResult = mountViewModel(nil, "")
		local AttachResult: () -> () = MountViewModelResult.attach()
		SearchQueryStateStoreModule.get().setHasText(true)
		ExpectFunction(MountViewModelResult.viewModel.replacesBody(false)).toBe(true)
		AttachResult()
		MountViewModelResult.dispose()
	end)
	ItFunction("SHOULD keep an attached landing's hook WHEN another landing detaches, in either order", function()
		-- upvalues: Callback (upval), mountViewModel (upval), LatestSearchConfirmHostModule (upval), ExpectFunction (upval)
		Callback()
		local MountViewModelResult = mountViewModel()
		local MountViewModelResult1 = mountViewModel()
		local AttachResult: () -> () = MountViewModelResult.attach()
		local LatestSearchConfirmHostModuleResult = LatestSearchConfirmHostModule()
		local AttachResult1: () -> () = MountViewModelResult1.attach()
		local LatestSearchConfirmHostModuleResult1 = LatestSearchConfirmHostModule()
		ExpectFunction(LatestSearchConfirmHostModuleResult1).never.toBe(LatestSearchConfirmHostModuleResult)
		AttachResult()
		ExpectFunction(LatestSearchConfirmHostModule()).toBe(LatestSearchConfirmHostModuleResult1)
		local MountViewModelResult2 = mountViewModel()
		local AttachResult2: () -> () = MountViewModelResult2.attach()
		AttachResult1()
		ExpectFunction(LatestSearchConfirmHostModule()).never.toBeNil()
		AttachResult2()
		ExpectFunction(LatestSearchConfirmHostModule()).toBeNil()
		MountViewModelResult.dispose()
		MountViewModelResult1.dispose()
		MountViewModelResult2.dispose()
	end)
	ItFunction("SHOULD leave the older landing's hook when the newer one detaches", function()
		-- upvalues: Callback (upval), mountViewModel (upval), LatestSearchConfirmHostModule (upval), ExpectFunction (upval)
		Callback()
		local MountViewModelResult = mountViewModel()
		local MountViewModelResult1 = mountViewModel()
		local AttachResult: () -> () = MountViewModelResult.attach()
		local LatestSearchConfirmHostModuleResult = LatestSearchConfirmHostModule()
		MountViewModelResult1.attach()()
		ExpectFunction(LatestSearchConfirmHostModule()).toBe(LatestSearchConfirmHostModuleResult)
		AttachResult()
		ExpectFunction(LatestSearchConfirmHostModule()).toBeNil()
		MountViewModelResult.dispose()
		MountViewModelResult1.dispose()
	end)
	ItFunction("SHOULD close the layer and submit the search with the query when a search is confirmed", function()
		-- upvalues: Callback (upval), mountViewModel (upval), LatestSearchConfirmHostModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountViewModelResult = mountViewModel()
		local AttachResult: () -> () = MountViewModelResult.attach()
		LatestSearchConfirmHostModule()("roblox", "Games", "", 0)
		local List = {}
		
		for _, call in CallbackResult.calls do
			table.insert(List, call.method)
		end
		ExpectFunction(List[1]).toBe("goBack")
		ExpectFunction(List[#List]).toBe("navigate")
		local Call = CallbackResult.calls[#CallbackResult.calls]
		ExpectFunction(Call.arguments[1]).toBe("SearchResultsContainer")
		ExpectFunction(Call.arguments[2].searchKeyword).toBe("roblox")
		ExpectFunction(Call.arguments[2].searchType).toBe("Games")
		AttachResult()
		MountViewModelResult.dispose()
	end)
	ItFunction("SHOULD submit with the layer's search type when the confirm names none (the field's Enter)", function()
		-- upvalues: Callback (upval), mountViewModel (upval), LatestSearchConfirmHostModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountViewModelResult = mountViewModel()
		local AttachResult: () -> () = MountViewModelResult.attach()
		LatestSearchConfirmHostModule()("roblox", "", "", 0)
		local Call = CallbackResult.calls[#CallbackResult.calls]
		ExpectFunction(Call.arguments[1]).toBe("SearchResultsContainer")
		ExpectFunction(Call.arguments[2].searchType).toBe("Games")
		AttachResult()
		MountViewModelResult.dispose()
	end)
	ItFunction("SHOULD submit a suggestion with the layer's search type when the action names another", function()
		-- upvalues: Callback (upval), mountViewModel (upval), LatestSearchConfirmHostModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountViewModelResult = mountViewModel()
		local AttachResult: () -> () = MountViewModelResult.attach()
		LatestSearchConfirmHostModule()("roblox", "Players", "ro", 2)
		local Call = CallbackResult.calls[#CallbackResult.calls]
		ExpectFunction(Call.arguments[1]).toBe("SearchResultsContainer")
		ExpectFunction(Call.arguments[2].searchType).toBe("Games")
		AttachResult()
		MountViewModelResult.dispose()
	end)
end)
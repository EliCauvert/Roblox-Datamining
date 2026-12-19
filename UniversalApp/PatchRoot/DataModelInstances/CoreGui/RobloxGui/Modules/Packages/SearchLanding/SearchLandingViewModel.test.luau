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

local function mountViewModel()
	-- upvalues: CreateScopeModule (copy), SearchLandingPageExtensionsModule (copy), SearchLandingViewModelModule (copy)
	local Sent = {}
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
	
	SearchLandingViewModelModule({
		page = nil,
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
			return {}
		end,
		presentation = function(): string
			return "fullScreen"
		end,
		scope = ScopeModule,
		whileAttached = function(p1)
			-- upvalues: v1 (ref)
			v1 = p1
		end
	})
	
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
		end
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
local SponsoredTile = script:FindFirstAncestor("SponsoredTile")
local Parent = SponsoredTile.Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local FunnelModule = require(SponsoredTile.StoreExtensions.Funnel)

local function _()
	return {}
end

local function createState()
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(({}).listener)
	local Count = 0
	
	return {
		getListener = Signal,
		setListener = Signal2,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy)
			local t = {}
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), t (copy)
				Signal2(t.listener)
			end)
		end,
		identityCheck = function()
			-- upvalues: Count (ref)
			local Count1 = Count
			
			return function(): boolean
				-- upvalues: Count (upval), Count1 (copy)
				return Count == Count1
			end
		end,
		dispose = function() end
	}, function()
		-- upvalues: Count (ref)
		Count += 1
	end
end

local ApiFunction = FunnelModule.api

local function create(p1)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy), ApiFunction (copy)
	local State, State2 = createState()
	local Keep = ObserveIdentityFunction(p1.identity, "keep", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Keep (copy), State2 (copy)
		Keep()
		State2()
	end
	
	return {
		getListener = State.getListener,
		setListener = State.setListener,
		reset = State.reset,
		identityCheck = State.identityCheck,
		dispose = State.dispose,
		flowIdsFor = ApiFunction(State, p1).flowIdsFor
	}
end

return table.freeze({
	create = create,
	get = HostScopedModule("SponsoredTile.Funnel", create).get
})
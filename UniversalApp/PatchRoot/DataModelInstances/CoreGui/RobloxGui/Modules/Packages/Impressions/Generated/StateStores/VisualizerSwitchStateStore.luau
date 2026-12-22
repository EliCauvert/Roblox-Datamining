local Parent = script:FindFirstAncestor("Impressions").Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)

local function _()
	return { isEnabled = false }
end

local function createState()
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(({ isEnabled = false }).isEnabled)
	local Count = 0
	
	return {
		getIsEnabled = Signal,
		setIsEnabled = Signal2,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy)
			local config = { isEnabled = false }
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), config (copy)
				Signal2(config.isEnabled)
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

local function create(p1)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy)
	local State, State2 = createState()
	local Keep = ObserveIdentityFunction(p1.identity, "keep", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Keep (copy), State2 (copy)
		Keep()
		State2()
	end
	
	return State
end

return table.freeze({
	create = create,
	get = HostScopedModule("Impressions.VisualizerSwitch", create).get
})
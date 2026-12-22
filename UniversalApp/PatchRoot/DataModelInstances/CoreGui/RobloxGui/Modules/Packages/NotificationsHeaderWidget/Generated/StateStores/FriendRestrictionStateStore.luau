local NotificationsHeaderWidget = script:FindFirstAncestor("NotificationsHeaderWidget")
local Parent = NotificationsHeaderWidget.Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)

local function _()
	return { restricted = false }
end

local function createState()
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(({ restricted = false }).restricted)
	local Count = 0
	
	return {
		getRestricted = Signal,
		setRestricted = Signal2,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy)
			local config = { restricted = false }
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), config (copy)
				Signal2(config.restricted)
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

local function create(Host)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy)
	local State, State2 = createState()
	local Keep = ObserveIdentityFunction(Host.identity, "keep", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Keep (copy), State2 (copy)
		Keep()
		State2()
	end
	
	return State
end

return table.freeze({
	create = create,
	get = HostScopedModule("NotificationsHeaderWidget.FriendRestriction", function(Host)
		-- upvalues: create (copy), NotificationsHeaderWidget (copy)
		local CreateResult = create(Host)
		local StartResult = require(NotificationsHeaderWidget.FriendRestrictionDriver)({ host = Host, store = CreateResult }).start()
		local DisposeFunction = CreateResult.dispose
		
		function CreateResult.dispose()
			-- upvalues: StartResult (copy), DisposeFunction (copy)
			StartResult()
			DisposeFunction()
		end
		
		return CreateResult
	end).get
})
local Parent = script:FindFirstAncestor("SearchHeaderWidget").Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)

local function _()
	return { focusCount = 0, hasText = false, prefix = "" }
end

local function createState()
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy)
	local config = { focusCount = 0, hasText = false, prefix = "" }
	local Signal, Signal2 = SignalsModule.createSignal(config.focusCount)
	local Signal1, Signal2_1 = SignalsModule.createSignal(config.hasText)
	local Signal3, Signal2_2 = SignalsModule.createSignal(config.prefix)
	local Count = 0
	
	return {
		getFocusCount = Signal,
		setFocusCount = Signal2,
		getHasText = Signal1,
		setHasText = Signal2_1,
		getPrefix = Signal3,
		setPrefix = Signal2_2,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy)
			local config = { focusCount = 0, hasText = false, prefix = "" }
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), config (copy), Signal2_1 (upval), Signal2_2 (upval)
				Signal2(config.focusCount)
				Signal2_1(config.hasText)
				Signal2_2(config.prefix)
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
	local Clear = ObserveIdentityFunction(p1.identity, "clear", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Clear (copy), State2 (copy)
		Clear()
		State2()
	end
	
	return State
end

return table.freeze({
	create = create,
	get = HostScopedModule("SearchHeaderWidget.SearchQuery", create).get
})
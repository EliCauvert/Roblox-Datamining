local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local PopForcePickerModule = require(GamePlayButton.StoreExtensions.PopForcePicker)

local function _()
	return { selection = "", supported = false }
end

local function createState()
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy)
	local config = { selection = "", supported = false }
	local Signal, Signal2 = SignalsModule.createSignal(config.selection)
	local Signal1, Signal2_1 = SignalsModule.createSignal(config.supported)
	local Count = 0
	
	return {
		getSelection = Signal,
		setSelection = Signal2,
		getSupported = Signal1,
		setSupported = Signal2_1,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy)
			local config = { selection = "", supported = false }
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), config (copy), Signal2_1 (upval)
				Signal2(config.selection)
				Signal2_1(config.supported)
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

local ApiFunction = PopForcePickerModule.api

local function create(p1)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy), ApiFunction (copy)
	local State, State2 = createState()
	local Keep = ObserveIdentityFunction(p1.identity, "keep", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Keep (copy), State2 (copy)
		Keep()
		State2()
	end
	
	local ApiResult = ApiFunction(State, p1)
	
	return {
		getSelection = State.getSelection,
		setSelection = State.setSelection,
		getSupported = State.getSupported,
		setSupported = State.setSupported,
		reset = State.reset,
		identityCheck = State.identityCheck,
		dispose = State.dispose,
		getSnapshot = ApiResult.getSnapshot,
		refresh = ApiResult.refresh,
		select = ApiResult.select
	}
end

return table.freeze({
	create = create,
	get = HostScopedModule("GamePlayButton.PopForcePicker", create).get
})
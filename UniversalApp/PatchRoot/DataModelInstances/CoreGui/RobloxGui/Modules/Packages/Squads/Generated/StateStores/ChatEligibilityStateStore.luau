local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local ChatEligibilityModule = require(Squads.StoreExtensions.ChatEligibility)

local function _()
	return {
		isChatEnabled = false,
		isRetrieved = false,
		thirdPartyStatus = "Unknown"
	}
end

local function createState()
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy)
	local config = {
		isChatEnabled = false,
		isRetrieved = false,
		thirdPartyStatus = "Unknown"
	}
	local Signal, Signal2 = SignalsModule.createSignal(config.isChatEnabled)
	local Signal1, Signal2_1 = SignalsModule.createSignal(config.isRetrieved)
	local Signal3, Signal2_2 = SignalsModule.createSignal(config.metadata)
	local Signal4, Signal2_3 = SignalsModule.createSignal(config.thirdPartyStatus)
	local Count = 0
	
	return {
		getIsChatEnabled = Signal,
		setIsChatEnabled = Signal2,
		getIsRetrieved = Signal1,
		setIsRetrieved = Signal2_1,
		getMetadata = Signal3,
		setMetadata = Signal2_2,
		getThirdPartyStatus = Signal4,
		setThirdPartyStatus = Signal2_3,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy), Signal2_3 (copy)
			local config = {
				isChatEnabled = false,
				isRetrieved = false,
				thirdPartyStatus = "Unknown"
			}
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), config (copy), Signal2_1 (upval), Signal2_2 (upval), Signal2_3 (upval)
				Signal2(config.isChatEnabled)
				Signal2_1(config.isRetrieved)
				Signal2_2(config.metadata)
				Signal2_3(config.thirdPartyStatus)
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

local ApiFunction = ChatEligibilityModule.api

local function create(p1)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy), ApiFunction (copy)
	local State, State2 = createState()
	local Clear = ObserveIdentityFunction(p1.identity, "clear", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Clear (copy), State2 (copy)
		Clear()
		State2()
	end
	
	local ApiResult = ApiFunction(State, p1)
	
	return {
		getIsChatEnabled = State.getIsChatEnabled,
		setIsChatEnabled = State.setIsChatEnabled,
		getIsRetrieved = State.getIsRetrieved,
		setIsRetrieved = State.setIsRetrieved,
		getMetadata = State.getMetadata,
		setMetadata = State.setMetadata,
		getThirdPartyStatus = State.getThirdPartyStatus,
		setThirdPartyStatus = State.setThirdPartyStatus,
		reset = State.reset,
		identityCheck = State.identityCheck,
		dispose = State.dispose,
		applyMetadata = ApiResult.applyMetadata,
		applyThirdPartyStatus = ApiResult.applyThirdPartyStatus
	}
end

return table.freeze({
	create = create,
	get = HostScopedModule("Squads.ChatEligibility", create).get
})
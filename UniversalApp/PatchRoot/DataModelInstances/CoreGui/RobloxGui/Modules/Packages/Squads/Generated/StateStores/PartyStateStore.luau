local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local PartyModule = require(Squads.StoreExtensions.Party)

local function _()
	return { isFrozen = false, isJoining = false }
end

local function createState()
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy)
	local config = { isFrozen = false, isJoining = false }
	local Signal, Signal2 = SignalsModule.createSignal(config.isFrozen)
	local Signal1, Signal2_1 = SignalsModule.createSignal(config.isJoining)
	local Signal3, Signal2_2 = SignalsModule.createSignal(config.party)
	local Count = 0
	
	return {
		getIsFrozen = Signal,
		setIsFrozen = Signal2,
		getIsJoining = Signal1,
		setIsJoining = Signal2_1,
		getParty = Signal3,
		setParty = Signal2_2,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy)
			local config = { isFrozen = false, isJoining = false }
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), config (copy), Signal2_1 (upval), Signal2_2 (upval)
				Signal2(config.isFrozen)
				Signal2_1(config.isJoining)
				Signal2_2(config.party)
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

local ApiFunction = PartyModule.api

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
		getIsFrozen = State.getIsFrozen,
		setIsFrozen = State.setIsFrozen,
		getIsJoining = State.getIsJoining,
		setIsJoining = State.setIsJoining,
		getParty = State.getParty,
		setParty = State.setParty,
		reset = State.reset,
		identityCheck = State.identityCheck,
		dispose = State.dispose,
		adoptStored = ApiResult.adoptStored,
		applyParty = ApiResult.applyParty,
		clearParty = ApiResult.clearParty,
		getIsInParty = ApiResult.getIsInParty,
		getMembers = ApiResult.getMembers,
		getParentChannelId = ApiResult.getParentChannelId,
		getPartyId = ApiResult.getPartyId,
		getPartySize = ApiResult.getPartySize,
		getSelfPermissions = ApiResult.getSelfPermissions
	}
end

return table.freeze({
	create = create,
	get = HostScopedModule("Squads.Party", create).get
})
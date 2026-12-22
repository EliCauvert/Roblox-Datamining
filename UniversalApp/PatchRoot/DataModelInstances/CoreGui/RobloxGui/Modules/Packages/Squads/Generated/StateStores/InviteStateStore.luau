local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local InviteModule = require(Squads.StoreExtensions.Invite)

local function _()
	return { isInvitePending = false }
end

local function createState()
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy)
	local config = { isInvitePending = false }
	local Signal, Signal2 = SignalsModule.createSignal(config.blockedPartyId)
	local Signal1, Signal2_1 = SignalsModule.createSignal(config.currentInvite)
	local Signal3, Signal2_2 = SignalsModule.createSignal(config.isInvitePending)
	local Count = 0
	
	return {
		getBlockedPartyId = Signal,
		setBlockedPartyId = Signal2,
		getCurrentInvite = Signal1,
		setCurrentInvite = Signal2_1,
		getIsInvitePending = Signal3,
		setIsInvitePending = Signal2_2,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy)
			local config = { isInvitePending = false }
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), config (copy), Signal2_1 (upval), Signal2_2 (upval)
				Signal2(config.blockedPartyId)
				Signal2_1(config.currentInvite)
				Signal2_2(config.isInvitePending)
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

local ApiFunction = InviteModule.api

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
		getBlockedPartyId = State.getBlockedPartyId,
		setBlockedPartyId = State.setBlockedPartyId,
		getCurrentInvite = State.getCurrentInvite,
		setCurrentInvite = State.setCurrentInvite,
		getIsInvitePending = State.getIsInvitePending,
		setIsInvitePending = State.setIsInvitePending,
		reset = State.reset,
		identityCheck = State.identityCheck,
		dispose = State.dispose,
		block = ApiResult.block,
		createExperienceInvite = ApiResult.createExperienceInvite,
		dismissInvite = ApiResult.dismissInvite,
		getHasCurrentInvite = ApiResult.getHasCurrentInvite,
		getIsPending = ApiResult.getIsPending,
		receiveInvite = ApiResult.receiveInvite,
		unblock = ApiResult.unblock,
		updateInvite = ApiResult.updateInvite
	}
end

return table.freeze({
	create = create,
	get = HostScopedModule("Squads.Invite", create).get
})
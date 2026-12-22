local Parent = script:FindFirstAncestor("SquadsDev").Parent.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)

local function toMembers(Party)
	if Party == nil then
		return nil
	end
	local List = {}
	
	for _, UserId in Party do
		table.insert(List, { userId = UserId })
	end
	return List
end

return function(p1)
	-- upvalues: SignalsModule (copy), toMembers (copy), PromiseModule (copy), GetRuntimeHostFunction (copy)
	local Signal, Signal2 = SignalsModule.createSignal((toMembers(if p1 then p1.party else nil)))
	local Signal1, Signal2_1 = SignalsModule.createSignal(if p1 and p1.isPending then true else false)
	local CreateCalls = {}
	local DelayResult = nil
	
	return {
		getMembers = Signal,
		getPartySize = SignalsModule.createComputed(function(p2): number
			-- upvalues: Signal (copy)
			local SignalResult = Signal(p2)
			
			return if SignalResult then #SignalResult else 0
		end),
		getIsInParty = SignalsModule.createComputed(function(p2): boolean
			-- upvalues: Signal (copy)
			return Signal(p2) ~= nil
		end),
		getPartyId = SignalsModule.createComputed(function(p2)
			-- upvalues: Signal (copy)
			return if Signal(p2) == nil then nil else "fake-party"
		end),
		getIsInvitePending = Signal1,
		createCalls = CreateCalls,
		setParty = function(p2)
			-- upvalues: Signal2 (copy), toMembers (upval)
			Signal2((toMembers(p2)))
		end,
		setIsInvitePending = function(p2)
			-- upvalues: Signal2_1 (copy)
			Signal2_1(p2)
		end,
		createExperienceInvite = function(p2)
			-- upvalues: CreateCalls (copy), Signal (copy), PromiseModule (upval), DelayResult (ref), Signal2_1 (copy), GetRuntimeHostFunction (upval)
			table.insert(CreateCalls, p2)
			
			if Signal(false) == nil then
				return PromiseModule.resolve(nil)
			end
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			Signal2_1(true)
			DelayResult = GetRuntimeHostFunction().clock.delay(2, function()
				-- upvalues: DelayResult (upval), Signal2_1 (upval)
				DelayResult = nil
				Signal2_1(false)
			end)
			
			return PromiseModule.resolve("fake-experience-invite")
		end
	}
end
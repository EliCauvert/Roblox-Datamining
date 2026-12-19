local Parent = script:FindFirstAncestor("AppFocus").Parent
local SignalsModule = require(Parent.Signals)

local function createButtonHoldStore(p1)
	-- upvalues: SignalsModule (copy)
	local Clock = p1.clock
	local Signal, Signal2 = SignalsModule.createSignal({})
	local Tbl = {}
	local Count = 0
	local Connection = nil
	
	local function _()
		-- upvalues: Tbl (copy), Signal2 (copy)
		local GetProgresses = {}
		
		for i, value in Tbl do
			GetProgresses[i] = value.getProgress
		end
		Signal2(GetProgresses)
	end
	
	local function step()
		-- upvalues: Clock (copy), Tbl (copy)
		local NowResult = Clock.now()
		
		for _, value in Tbl do
			value.setProgress((math.clamp((NowResult - value.startedAt) / value.holdSec, 0, 1)))
		end
	end
	
	return {
		getHolds = Signal,
		start = function(Key, HoldSec)
			-- upvalues: Tbl (copy), SignalsModule (upval), Clock (copy), Count (ref), Connection (ref), p1 (copy), step (copy), Signal2 (copy)
			if Tbl[Key] ~= nil then return end
			local Signal, Signal2_1 = SignalsModule.createSignal(0)
			Tbl[Key] = {
				getProgress = Signal,
				startedAt = Clock.now(),
				holdSec = HoldSec,
				setProgress = Signal2_1
			}
			Count += 1
			
			if Connection == nil then
				Connection = p1.frames():Connect(step)
			end
			local GetProgresses = {}
			
			for i, value in Tbl do
				GetProgresses[i] = value.getProgress
			end
			Signal2(GetProgresses)
		end,
		stop = function(Key)
			-- upvalues: Tbl (copy), Count (ref), Connection (ref), Signal2 (copy)
			if Tbl[Key] == nil then return end
			Tbl[Key] = nil
			Count -= 1
			
			if Count == 0 and Connection ~= nil then
				Connection:Disconnect()
				Connection = nil
			end
			local GetProgresses = {}
			
			for i, value in Tbl do
				GetProgresses[i] = value.getProgress
			end
			Signal2(GetProgresses)
		end,
		dispose = function()
			-- upvalues: Connection (ref), Tbl (copy), Count (ref)
			if Connection ~= nil then
				Connection:Disconnect()
				Connection = nil
			end
			table.clear(Tbl)
			Count = 0
		end
	}
end

local AppFocusButtonHoldStore = require(Parent.Host.hostScoped)("AppFocus.buttonHoldStore", function(p2)
	-- upvalues: createButtonHoldStore (copy), Parent (copy)
	return (createButtonHoldStore({
		clock = p2.clock,
		frames = require(Parent.EngineSignals.engineMembers).heartbeat
	}))
end)

return {
	createButtonHoldStore = createButtonHoldStore,
	getButtonHoldStore = function()
		-- upvalues: AppFocusButtonHoldStore (copy)
		return AppFocusButtonHoldStore.get()
	end
}
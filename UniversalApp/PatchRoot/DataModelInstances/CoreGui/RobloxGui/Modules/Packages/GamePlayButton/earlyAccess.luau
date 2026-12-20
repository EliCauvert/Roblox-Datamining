local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SignalsModule = require(Parent.Signals)
local PlusSubscriptionModule = require(script.Parent.plusSubscription)
local config = {
	resolveUnlockTimestamp = function(Text: string, Floored: number)
		local IsSegmentMatch = string.sub(Text, 1, 1) == "+"
		local Number: number? = tonumber(if IsSegmentMatch then string.sub(Text, 2) else Text)
		
		return if Number == nil or Number == 0 then nil elseif IsSegmentMatch then Floored + Number else Number
	end,
	countdownText = function(p1, NewNowResult): string
		if p1 == nil then
			return ""
		end
		local Value = p1 - NewNowResult
		
		if Value <= 0 then
			return ""
		end
		local Largest = math.max(math.floor(Value), 0)
		local Floored = math.floor(Largest / 86400)
		local Floored1 = math.floor(Largest % 86400 / 3600)
		local Floored2 = math.floor(Largest % 3600 / 60)
		local LargestRemainder = Largest % 60
		local List = {}
		
		if Floored > 0 then
			table.insert(List, string.format("%dd", Floored))
		end
		if Floored1 > 0 then
			table.insert(List, string.format("%dh", Floored1))
		end
		if Floored2 > 0 then
			table.insert(List, string.format("%dm", Floored2))
		end
		table.insert(List, string.format("%ds", LargestRemainder))
		
		return table.concat(List, " ")
	end
}

function config.start(Callback: (any) -> (), p1, Callback2)
	-- upvalues: GetRuntimeHostFunction (copy), HostFlagsModule (copy), SignalsModule (copy), config (copy), PlusSubscriptionModule (copy), Parent (copy)
	local RuntimeHost = GetRuntimeHostFunction()
	local HostFlagsModuleResult = HostFlagsModule()
	local Floored = math.floor(RuntimeHost.clock.wallTimeMillis() / 1000)
	local NowResult = RuntimeHost.clock.now()
	
	local function _()
		-- upvalues: Floored (copy), RuntimeHost (copy), NowResult (copy)
		return Floored + (RuntimeHost.clock.now() - NowResult)
	end
	
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: Callback2 (copy), config (upval), HostFlagsModuleResult (copy), Floored (copy)
		return if Callback2(p2) then config.resolveUnlockTimestamp(HostFlagsModuleResult.FStringR20UniverseAccessTime, Floored) else nil
	end)
	local Signal, Signal2 = SignalsModule.createSignal("")
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	local Callback1: (() -> ())? = nil
	local Callback3: (() -> ())? = nil
	
	local function cancelTimers()
		-- upvalues: Callback1 (ref), Callback3 (ref)
		if Callback1 then
			Callback1()
			Callback1 = nil
		end
		if Callback3 then
			Callback3()
			Callback3 = nil
		end
	end
	
	local Computed1 = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: Callback2 (copy), Signal1 (copy)
		return Callback2(p2) and Signal1(p2) > 0
	end)
	local Computed2 = SignalsModule.createComputed(function(p2)
		-- upvalues: Callback2 (copy), PlusSubscriptionModule (upval)
		return Callback2(p2) and PlusSubscriptionModule.gainedRobloxSubscriptionThisSession(p2)
	end)
	Callback(function(p2)
		-- upvalues: cancelTimers (copy), Computed (copy), Callback1 (ref), Callback3 (ref), Signal2_1 (copy), Signal2 (copy), config (upval), Floored (copy), RuntimeHost (copy), NowResult (copy), HostFlagsModuleResult (copy), Signal1 (copy), Computed1 (copy), Computed2 (copy), Parent (upval), p1 (copy)
		p2.onDispose(cancelTimers)
		p2.effect(function(p3)
			-- upvalues: Computed (upval), Callback1 (upval), Callback3 (upval), Signal2_1 (upval), Signal2 (upval), config (upval), Floored (upval), RuntimeHost (upval), NowResult (upval), HostFlagsModuleResult (upval)
			local ComputedResult = Computed(p3)
			
			if Callback1 then
				Callback1()
				Callback1 = nil
			end
			if Callback3 then
				Callback3()
				Callback3 = nil
			end
			Signal2_1(0)
			Signal2(config.countdownText(ComputedResult, Floored + (RuntimeHost.clock.now() - NowResult)))
			
			if ComputedResult == nil then return end
			local function tick()
				-- upvalues: Signal2 (upval), config (upval), ComputedResult (copy), Floored (upval), RuntimeHost (upval), NowResult (upval), Callback1 (upval), tick (copy)
				Signal2(config.countdownText(ComputedResult, Floored + (RuntimeHost.clock.now() - NowResult)))
				Callback1 = if ComputedResult - (Floored + (RuntimeHost.clock.now() - NowResult)) > 0 then RuntimeHost.clock.delay(1, tick) else nil
			end
			
			if ComputedResult - (Floored + (RuntimeHost.clock.now() - NowResult)) > 0 then
				Callback1 = RuntimeHost.clock.delay(1, tick)
			end
			local Count = 0
			
			local function poll()
				-- upvalues: Count (ref), Signal2_1 (upval), Callback3 (upval), HostFlagsModuleResult (upval), RuntimeHost (upval), poll (copy)
				Count += 1
				Signal2_1(Count)
				Callback3 = if Count < HostFlagsModuleResult.FIntEarlyAccessMaxPollAttempts then RuntimeHost.clock.delay(HostFlagsModuleResult.FIntEarlyAccessPollIntervalSeconds, poll) else nil
			end
			
			Callback3 = RuntimeHost.clock.delay(math.max(ComputedResult - (Floored + (RuntimeHost.clock.now() - NowResult)), 0), poll)
		end)
		p2.effect(function(p3)
			-- upvalues: Signal1 (upval), Computed1 (upval), Computed2 (upval), Parent (upval), p1 (upval)
			Signal1(p3)
			
			if Computed1(p3) or Computed2(p3) then
				require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().refetch(p1):catch(function() end)
				require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().refetch(p1):catch(function() end)
			end
		end)
	end)
	
	return {
		unlockTimestamp = Computed,
		countdownText = Signal,
		isPendingUnlock = Computed1
	}
end

return table.freeze(config)
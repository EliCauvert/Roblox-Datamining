-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local NewResult = require(TimeToInteractiveTracker.Logger):new(script.Name)
local FFlagDebugTimeToInteractiveTrackerModule = require(TimeToInteractiveTracker.Utils.FFlagDebugTimeToInteractiveTracker)
local FFlagTimeToInteractiveTrackerWarningsRequireDebugModule = require(TimeToInteractiveTracker.Utils.FFlagTimeToInteractiveTrackerWarningsRequireDebug)
local _ = require(script.Parent.Parent.types)
local NowModule = require(TimeToInteractiveTracker.Utils.now)
local GetMemoryMbModule = require(TimeToInteractiveTracker.Utils.getMemoryMb)
local FFlagTTITrackerMemoryTrackingModule = require(TimeToInteractiveTracker.Utils.FFlagTTITrackerMemoryTracking)

return function(Callback, Callback1)
	-- upvalues: NowModule (copy), FFlagTimeToInteractiveTrackerWarningsRequireDebugModule (copy), FFlagDebugTimeToInteractiveTrackerModule (copy), NewResult (copy), FFlagTTITrackerMemoryTrackingModule (copy), GetMemoryMbModule (copy)
	return function(p1, Name, p2)
		-- upvalues: NowModule (upval), Callback (copy), FFlagTimeToInteractiveTrackerWarningsRequireDebugModule (upval), FFlagDebugTimeToInteractiveTrackerModule (upval), NewResult (upval), FFlagTTITrackerMemoryTrackingModule (upval), GetMemoryMbModule (upval), Callback1 (copy)
		local NowModuleResult = NowModule()
		local CallbackResultEntry = Callback(false)[p1]
		
		if CallbackResultEntry and CallbackResultEntry.startTime then
			local ScaledNowModuleResult = (NowModuleResult - CallbackResultEntry.startTime) * 1000
			local MemoryMbModule = if FFlagTTITrackerMemoryTrackingModule then GetMemoryMbModule() else nil
			local Data = {
				name = Name,
				id = if p2 then p2.id else nil,
				timestamp = NowModuleResult,
				deltaMs = ScaledNowModuleResult,
				totalMemoryMB = if MemoryMbModule then MemoryMbModule.totalMemoryMB else nil,
				luaHeapMB = if MemoryMbModule then MemoryMbModule.luaHeapMB else nil
			}
			Callback1(function(Tbl1)
				-- upvalues: p1 (copy), Data (copy)
				local Tbl = Tbl1[p1]
				
				if Tbl then
					local Copy = table.clone(Tbl1)
					local Copy1 = table.clone(Tbl)
					local Copy2 = if Copy1.milestones then table.clone(Copy1.milestones) else {}
					table.insert(Copy2, Data)
					Copy1.milestones = Copy2
					Copy[p1] = Copy1
					
					return Copy
				else
					return Tbl1
				end
			end)
			
			return
		end
		if not FFlagTimeToInteractiveTrackerWarningsRequireDebugModule then
			NewResult:warning(`called before trackStart for eventName={p1}`)
		elseif FFlagDebugTimeToInteractiveTrackerModule then
			NewResult:warning(`called before trackStart for eventName={p1}`)
		end
	end
end
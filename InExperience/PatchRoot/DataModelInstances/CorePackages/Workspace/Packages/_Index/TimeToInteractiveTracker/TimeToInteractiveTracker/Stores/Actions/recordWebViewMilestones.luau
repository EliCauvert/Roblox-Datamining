-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local NewResult = require(TimeToInteractiveTracker.Logger):new(script.Name)
local FFlagDebugTimeToInteractiveTrackerModule = require(TimeToInteractiveTracker.Utils.FFlagDebugTimeToInteractiveTracker)
local _ = require(script.Parent.Parent.types)
local _ = require(TimeToInteractiveTracker.Milestones.types)
local ConstantsModule = require(TimeToInteractiveTracker.Milestones.constants)

return function(Callback, Callback1)
	-- upvalues: FFlagDebugTimeToInteractiveTrackerModule (copy), NewResult (copy), ConstantsModule (copy)
	return function(p1, List)
		-- upvalues: Callback (copy), FFlagDebugTimeToInteractiveTrackerModule (upval), NewResult (upval), ConstantsModule (upval), Callback1 (copy)
		if #List == 0 then return end
		local CallbackResultEntry = Callback(false)[p1]
		
		if FFlagDebugTimeToInteractiveTrackerModule and (not CallbackResultEntry or not CallbackResultEntry.startTime) then
			NewResult:warning(`called before trackStart for eventName={p1}`)
		end
		if not CallbackResultEntry or not CallbackResultEntry.startTime then return end
		local StartTime = CallbackResultEntry.startTime
		local Subphase = ConstantsModule.DataProcessingCompleted.Subphase
		
		local function materializeSubphases(Subphases)
			-- upvalues: StartTime (copy), Subphase (copy)
			if Subphases == nil then
				return nil
			end
			local List = {}
			
			for _, Subphas in Subphases do
				local NewStartTime = StartTime + Subphas.deltaMs / 1000
				table.insert(List, if Subphas.name == Subphase.Decode or Subphas.name == Subphase.DataUpdate or Subphas.name == Subphase.TreeBuild then {
					name = Subphas.name,
					timestamp = NewStartTime,
					deltaMs = Subphas.deltaMs
				} else {
					name = Subphas.name,
					timestamp = NewStartTime,
					deltaMs = Subphas.deltaMs
				})
			end
			return List
		end
		
		local List1 = {}
		
		for _, Value in List do
			table.insert(List1, {
				name = Value.name,
				id = Value.id,
				timestamp = StartTime + Value.deltaMs / 1000,
				deltaMs = Value.deltaMs,
				subphases = materializeSubphases(Value.subphases)
			})
		end
		Callback1(function(Tbl)
			-- upvalues: p1 (copy), List1 (copy)
			local Entry = Tbl[p1]
			
			if not Entry then
				return Tbl
			end
			local Copy = table.clone(Tbl)
			local Copy1 = table.clone(Entry)
			local Copy2 = if Copy1.milestones then table.clone(Copy1.milestones) else {}
			
			for _, Value in List1 do
				table.insert(Copy2, Value)
			end
			Copy1.milestones = Copy2
			Copy[p1] = Copy1
			
			return Copy
		end)
	end
end
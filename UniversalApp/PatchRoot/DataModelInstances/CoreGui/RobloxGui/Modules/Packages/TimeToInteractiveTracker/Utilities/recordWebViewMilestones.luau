local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local Parent = TimeToInteractiveTracker.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local MilestoneNamesModule = require(TimeToInteractiveTracker.Milestones.MilestoneNames)
local TimeToInteractiveTracker1 = require(Parent.Host.createLogger)("TimeToInteractiveTracker")

return function(p1, EventName, List)
	-- upvalues: HostFlagsModule (copy), TimeToInteractiveTracker1 (copy), MilestoneNamesModule (copy)
	if #List == 0 then return end
	local v1 = p1[EventName]
	
	if v1 and v1.startTime then
		local StartTime = v1.startTime
		local Subphase = MilestoneNamesModule.DataProcessingCompleted.Subphase
		
		local function materializeSubphases(Subphases)
			-- upvalues: StartTime (copy), Subphase (copy)
			if Subphases == nil then
				return nil
			end
			local List = {}
			
			for _, subphas in Subphases do
				local NewStartTime = StartTime + subphas.deltaMs / 1000
				table.insert(List, if subphas.name == Subphase.Decode or subphas.name == Subphase.DataUpdate or subphas.name == Subphase.TreeBuild then {
					name = subphas.name,
					timestamp = NewStartTime,
					deltaMs = subphas.deltaMs
				} else {
					name = subphas.name,
					timestamp = NewStartTime,
					deltaMs = subphas.deltaMs
				})
			end
			return List
		end
		
		local List1 = {}
		
		for _, value in List do
			table.insert(List1, {
				name = value.name,
				id = value.id,
				timestamp = StartTime + value.deltaMs / 1000,
				deltaMs = value.deltaMs,
				subphases = materializeSubphases(value.subphases)
			})
		end
		local Milestones = v1.milestones or {}
		for _, value1 in List1 do
			table.insert(Milestones, value1)
		end
		v1.milestones = Milestones
		
		return
	elseif HostFlagsModule().FFlagDebugTimeToInteractiveTracker then
		TimeToInteractiveTracker1.warning(`called before trackStart for eventName={EventName}`, { eventName = EventName })
	end
end
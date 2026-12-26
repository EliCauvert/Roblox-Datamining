-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local HttpService = game:GetService("HttpService")
local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local _ = require(TimeToInteractiveTracker.Stores.types)
local _ = require(TimeToInteractiveTracker.Milestones.types)
local FFlagTTITrackerMemoryTrackingModule = require(script.Parent.FFlagTTITrackerMemoryTracking)
local ConstantsModule = require(TimeToInteractiveTracker.Milestones.constants)
local T = {}
local T1 = {}

for _, Value in ConstantsModule do
	if type(Value) == "string" then
		T[Value] = true
	else
		T[Value.Name] = true
		
		for _, Value1 in Value.Subphase do
			T1[Value1] = true
		end
	end
end
local function sanitizeIdSegment(Text: string)
	return Text:gsub("[^%w_%-]", "_"):sub(1, 40)
end

return {
	findLastMilestoneIndex = function(p1, Name): number?
		for i = #p1, 1, -1 do
			if p1[i].name == Name then
				return i
			end
		end
		return nil
	end,
	deepCloneMilestones = function(Tbl)
		local Copy = table.clone(Tbl)
		
		for i, Value in Copy do
			local Copy1 = table.clone(Value)
			
			if Copy1.subphases then
				local Copy2 = table.clone(Copy1.subphases)
				
				for i1, Value1 in Copy2 do
					Copy2[i1] = table.clone(Value1)
				end
				Copy1.subphases = Copy2
			end
			if Copy1.requests then
				local Copy3 = table.clone(Copy1.requests)
				
				for i2, Value2 in Copy3 do
					Copy3[i2] = table.clone(Value2)
				end
				Copy1.requests = Copy3
			end
			Copy[i] = Copy1
		end
		return Copy
	end,
	encodeMilestonesJSON = function(Input)
		-- upvalues: HttpService (copy)
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), Input (copy)
			return HttpService:JSONEncode(Input)
		end)
		
		return if Success then Result else nil
	end,
	milestonesToProto = function(List)
		local List1 = {}
		
		for _, Value in List do
			local Data = {
				name = Value.name,
				timestamp_seconds = Value.timestamp,
				delta_ms = Value.deltaMs,
				total_memory_mb = Value.totalMemoryMB,
				lua_heap_mb = Value.luaHeapMB
			}
			
			if Value.id then
				Data.id = Value.id
			end
			if Value.subphases then
				local Subphases = {}
				
				for _, Subphas in Value.subphases do
					table.insert(Subphases, {
						name = Subphas.name,
						timestamp_seconds = Subphas.timestamp,
						delta_ms = Subphas.deltaMs or 0
					})
				end
				Data.subphases = Subphases
			end
			if Value.requests then
				local Requests = {}
				
				for _, Request in Value.requests do
					table.insert(Requests, {
						name = Request.name,
						timestamp_seconds = Request.timestamp,
						delta_ms = Request.deltaMs or 0
					})
				end
				Data.requests = Requests
			end
			table.insert(List1, Data)
		end
		return List1
	end,
	generateMilestoneStats = function(Text, List)
		-- upvalues: FFlagTTITrackerMemoryTrackingModule (copy)
		local List1 = {}
		
		for _, Value in List do
			local Text1 = Text .. "_" .. (if Value.id then Value.name .. "__" .. Value.id else Value.name)
			local Data = { eventName = Text1, deltaMs = Value.deltaMs }
			
			if FFlagTTITrackerMemoryTrackingModule then
				Data.totalMemoryMB = Value.totalMemoryMB
				Data.luaHeapMB = Value.luaHeapMB
			end
			table.insert(List1, Data)
			
			if Value.subphases then
				for _, Subphas in Value.subphases do
					table.insert(List1, {
						eventName = Text1 .. "_sp_" .. Subphas.name,
						deltaMs = Subphas.deltaMs or 0
					})
				end
			end
			if Value.requests then
				for _, Request in Value.requests do
					table.insert(List1, {
						eventName = Text1 .. "_rq_" .. Request.name,
						deltaMs = Request.deltaMs or 0
					})
				end
			end
		end
		return List1
	end,
	milestonesToPointsFields = function(List)
		-- upvalues: T (copy), FFlagTTITrackerMemoryTrackingModule (copy), T1 (copy)
		local LuaHeapMBs = {}
		
		for _, Value in List do
			if T[Value.name] then
				local Text: string = if Value.id == nil or Value.id == "" then "" else "__" .. Value.id:gsub("[^%w_%-]", "_"):sub(1, 40)
				local Text1 = "ms_" .. Value.name .. Text
				LuaHeapMBs[Text1] = Value.deltaMs
				
				if FFlagTTITrackerMemoryTrackingModule then
					if Value.totalMemoryMB then
						LuaHeapMBs[Text1 .. "_total_memory_mb"] = Value.totalMemoryMB
					end
					if Value.luaHeapMB then
						LuaHeapMBs[Text1 .. "_lua_heap_mb"] = Value.luaHeapMB
					end
				end
				if Value.subphases then
					for _, Subphas in Value.subphases do
						if T1[Subphas.name] then
							LuaHeapMBs[Text1 .. "_sp_" .. Subphas.name] = Subphas.deltaMs or 0
						end
					end
				end
			end
		end
		return LuaHeapMBs
	end
}
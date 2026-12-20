local Parent = script:FindFirstAncestor("TimeToInteractiveTracker").Parent
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)

local function _(p1)
	-- upvalues: EncodeJsonModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: EncodeJsonModule (upval), p1 (copy)
		return EncodeJsonModule(p1)
	end)
	
	return if Success then Result else tostring(p1)
end

local function formatMilestones(List): string
	if not List or #List == 0 then
		return ""
	end
	local List1 = {}
	
	for _, value in List do
		table.insert(List1, ("  %s %.0fms%s"):format(value.name, value.deltaMs, if value.totalMemoryMB or value.luaHeapMB then (" [mem: total=%.1fMB lua=%.1fMB]"):format(value.totalMemoryMB or 0, value.luaHeapMB or 0) else ""))
		
		if value.subphases then
			for _, subphas in value.subphases do
				table.insert(List1, ("    -> %s %.0fms"):format(subphas.name, subphas.deltaMs or 0))
			end
		end
		if value.requests then
			for _, request in value.requests do
				table.insert(List1, ("    -> [req] %s %.0fms"):format(request.name, request.deltaMs or 0))
			end
		end
	end
	return "\n" .. table.concat(List1, "\n")
end

return function(p1, p2, p3, p4, p5)
	-- upvalues: HostFlagsModule (copy), EncodeJsonModule (copy), formatMilestones (copy)
	if HostFlagsModule().FFlagDebugTimeToInteractiveTracker then
		local TimeToInteractiveTrackerName: string = ("[TimeToInteractiveTracker][%s]"):format(p1)
		local Success, Result = pcall(function()
			-- upvalues: EncodeJsonModule (upval), p4 (copy)
			return EncodeJsonModule(p4)
		end)
		local Result1 = if Success then Result else tostring(p4)
		local List = { TimeToInteractiveTrackerName, p2 }
		
		if p3 ~= nil then
			table.insert(List, ("%.0fms"):format(p3))
		end
		if Result1 ~= "" then
			table.insert(List, Result1)
		end
		local FormatMilestonesResult = formatMilestones(p5)
		
		if FormatMilestonesResult ~= "" then
			table.insert(List, FormatMilestonesResult)
		end
		print(table.unpack(List))
	end
end
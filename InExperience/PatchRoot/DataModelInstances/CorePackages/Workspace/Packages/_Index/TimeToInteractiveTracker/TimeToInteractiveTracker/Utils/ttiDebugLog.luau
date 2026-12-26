-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.Parent.Stores.types)
local FFlagDebugTimeToInteractiveTrackerModule = require(script.Parent.FFlagDebugTimeToInteractiveTracker)

local function formatPayload(Input) --[[ Line: 9 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: HttpService (copy)
	if Input == nil then
		return ""
	elseif type(Input) == "table" then
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), Input (copy)
			return HttpService:JSONEncode(Input)
		end)
		
		return if Success then Result else tostring(Input)
	else
		return (tostring(Input))
	end
end

local function formatMilestones(List): string
	if not List or #List == 0 then
		return ""
	end
	local List1 = {}
	
	for _, Value in List do
		local Message: string = if Value.totalMemoryMB or Value.luaHeapMB then (" [mem: total=%.1fMB lua=%.1fMB]"):format(Value.totalMemoryMB or 0, Value.luaHeapMB or 0) else ""
		table.insert(List1, ("  %s %.0fms%s"):format(Value.name, Value.deltaMs, Message))
		
		if Value.subphases then
			for _, Subphas in Value.subphases do
				table.insert(List1, ("    -> %s %.0fms"):format(Subphas.name, Subphas.deltaMs or 0))
			end
		end
		if Value.requests then
			for _, Request in Value.requests do
				table.insert(List1, ("    -> [req] %s %.0fms"):format(Request.name, Request.deltaMs or 0))
			end
		end
	end
	return "\n" .. table.concat(List1, "\n")
end

return function(p1, p2, p3, p4, p5)
	-- upvalues: FFlagDebugTimeToInteractiveTrackerModule (copy), HttpService (copy), formatMilestones (copy), formatPayload (copy)
	if not FFlagDebugTimeToInteractiveTrackerModule then return end
	local TimeToInteractiveTrackerName: string = ("[TimeToInteractiveTracker][%s]"):format(p1)
	local FormatPayloadResult = formatPayload(p4)
	local List = { TimeToInteractiveTrackerName, p2 }
	
	if p3 ~= nil then
		table.insert(List, ("%.0fms"):format(p3))
	end
	if FormatPayloadResult ~= "" then
		table.insert(List, FormatPayloadResult)
	end
	local FormatMilestonesResult = formatMilestones(p5)
	
	if FormatMilestonesResult ~= "" then
		table.insert(List, FormatMilestonesResult)
	end
	print(table.unpack(List))
end
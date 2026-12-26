-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.LuauHeapTypes)
local RequestLuauHeapSnapshotModule = require(script.Parent.requestLuauHeapSnapshot)

return function(p1)
	-- upvalues: RequestLuauHeapSnapshotModule (copy), HttpService (copy)
	local Data = HttpService:JSONDecode((RequestLuauHeapSnapshotModule(p1)))
	
	if type(Data) ~= "table" or type(Data.Report) ~= "table" then
		error("The profiler returned an invalid snapshot.", 0)
	end
	local Report = Data.Report
	
	if type(Report.Graph) ~= "table" or type(Report.Graph.Children) ~= "table" or type(Report.TagBreakdown) ~= "table" or type(Report.MemcatBreakdown) ~= "table" or type(Report.UserdataBreakdown) ~= "table" then
		error("The profiler returned an invalid snapshot.", 0)
	end
	Report.Refs = Data.Refs
	
	return Report
end
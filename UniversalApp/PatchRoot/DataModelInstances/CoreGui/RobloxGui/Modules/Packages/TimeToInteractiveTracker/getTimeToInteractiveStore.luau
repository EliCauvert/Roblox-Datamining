local Parent = script:FindFirstAncestor("TimeToInteractiveTracker").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local TimeToInteractiveTrackerStores = require(Parent.Host.HostScope).declare("TimeToInteractiveTracker.stores", function()
	return (setmetatable({}, { __mode = "k" }))
end, { keepOnHostChange = true })

return function(p1)
	-- upvalues: RuntimeHostModule (copy), TimeToInteractiveTrackerStores (copy)
	local P0 = p1 or RuntimeHostModule.getRuntimeHost()
	local GetResult = TimeToInteractiveTrackerStores.get()
	local GetResultEntry = GetResult[P0]
	
	if GetResultEntry == nil then
		GetResultEntry = require(script.Parent.Stores.createTimeToInteractiveStore)(P0)
		GetResult[P0] = GetResultEntry
	end
	return GetResultEntry
end
local _ = script:FindFirstAncestor("PageRuntime").Parent
local ReadCommittingStoreModule = require(script.Parent.readCommittingStore)

return function(p1, p2, p3, Callback: (any) -> ())
	-- upvalues: ReadCommittingStoreModule (copy)
	if p1 == nil or p1.commit == nil then return end
	local CommittingStoreModule = ReadCommittingStoreModule(p1.getStore())
	
	if CommittingStoreModule == nil then return end
	local Success, Result = pcall(CommittingStoreModule.commit, p2, p3)
	
	if not Success then
		Callback(Result)
	end
end
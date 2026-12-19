local _ = script:FindFirstAncestor("TimeToInteractiveTracker").Parent
local GetTimeToInteractiveStoreModule = require(script.Parent.getTimeToInteractiveStore)
local StampNavigationCommitModule = require(script.Parent.Utilities.stampNavigationCommit)

return function(p1, p2)
	-- upvalues: StampNavigationCommitModule (copy), GetTimeToInteractiveStoreModule (copy)
	StampNavigationCommitModule(GetTimeToInteractiveStoreModule(p1), p2)
end
local CreateBugBashReportStoreModule = require(script.createBugBashReportStore)

return require(script:FindFirstAncestor("FriendsCalling").Parent.Signals).createComputed(function()
	-- upvalues: CreateBugBashReportStoreModule (copy)
	return CreateBugBashReportStoreModule()
end)
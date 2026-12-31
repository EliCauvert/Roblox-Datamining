local CreateCallSnackbarStoreModule = require(script.createCallSnackbarStore)

return require(script:FindFirstAncestor("FriendsCalling").Parent.Signals).createComputed(function()
	-- upvalues: CreateCallSnackbarStoreModule (copy)
	return CreateCallSnackbarStoreModule()
end)
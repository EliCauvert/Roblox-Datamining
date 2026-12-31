local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local GetCallSnackbarStoreModule = require(FriendsCalling.Stores.GetCallSnackbarStore)
local CallSnackbarModule = require(script.Parent.CallSnackbar)
local GetCallSnackbarMessageKeyModule = require(script.Parent.getCallSnackbarMessageKey)
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function(p1)
	-- upvalues: GetCallSnackbarStoreModule (copy), UseSignalStateFunction (copy), ReactModule (copy), CallSnackbarModule (copy), GetCallSnackbarMessageKeyModule (copy)
	local CallSnackbarStoreModule = GetCallSnackbarStoreModule(false)
	UseSignalStateFunction(CallSnackbarStoreModule.getSnackbar)
	local Snackbar = CallSnackbarStoreModule.getSnackbar(false)
	ReactModule.useEffect(function()
		-- upvalues: Snackbar (copy), CallSnackbarStoreModule (copy)
		if Snackbar == nil then return end
		local DelayedThread = task.delay(4, function()
			-- upvalues: CallSnackbarStoreModule (upval), Snackbar (upval)
			CallSnackbarStoreModule.dismiss(Snackbar)
		end)
		
		return function()
			-- upvalues: DelayedThread (copy)
			task.cancel(DelayedThread)
		end
	end, { Snackbar, CallSnackbarStoreModule })
	
	return if Snackbar == nil then nil else ReactModule.createElement("ScreenGui", {
		DisplayOrder = p1.displayOrder,
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		[ReactModule.Tag] = "data-testid=friends-calling-snackbar-screen"
	}, {
		Snackbar = ReactModule.createElement(CallSnackbarModule, {
			messageKey = GetCallSnackbarMessageKeyModule(Snackbar.message)
		})
	})
end
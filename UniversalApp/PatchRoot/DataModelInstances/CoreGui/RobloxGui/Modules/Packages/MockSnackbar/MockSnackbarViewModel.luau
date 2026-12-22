local Parent = script:FindFirstAncestor("MockSnackbar").Parent
local CreateChildrenModule = require(Parent.MarginFixture.createChildren)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local MockBottomSheetSheetRoutesModule = require(Parent.MockBottomSheet.Generated.MockBottomSheetSheetRoutes)
local config = { title = "LuaAppsNext.MockSnackbar.Toast.Saved" }
local list = {
	{ title = "LuaAppsNext.MockSnackbar.Toast.First" },
	{
		title = "LuaAppsNext.MockSnackbar.Toast.Second",
		shouldSlideIn = true
	},
	{ title = "LuaAppsNext.MockSnackbar.Toast.Third" }
}

return function(p1)
	-- upvalues: CreateChildrenModule (copy), GetRuntimeHostFunction (copy), config (copy), list (copy), MockBottomSheetSheetRoutesModule (copy)
	local ChildrenModule = CreateChildrenModule(p1)
	
	return {
		marginPopover = ChildrenModule.popover,
		marginMenu = ChildrenModule.menu,
		onShowToast = function()
			-- upvalues: GetRuntimeHostFunction (upval), config (upval)
			GetRuntimeHostFunction().showSnackbar(config)
		end,
		onShowThree = function()
			-- upvalues: GetRuntimeHostFunction (upval), list (upval)
			local RuntimeHost = GetRuntimeHostFunction()
			
			for _, value in list do
				RuntimeHost.showSnackbar(value)
			end
			RuntimeHost.showSnackbar(list[1])
		end,
		onShowOverSurfaces = function()
			-- upvalues: GetRuntimeHostFunction (upval), MockBottomSheetSheetRoutesModule (upval), config (upval)
			local RuntimeHost = GetRuntimeHostFunction()
			local Callback = nil
			
			local function closeDialog()
				-- upvalues: Callback (ref)
				if Callback then
					Callback()
				end
			end
			
			Callback = RuntimeHost.showDialog({
				title = "A Dialog under the Snackbar",
				body = "The Snackbar draws above this Dialog and the Sheet.",
				isLocalized = true,
				actions = {
					{
						text = "Confirm",
						variant = "Emphasis",
						onActivated = closeDialog
					},
					{
						text = "Cancel",
						variant = "Standard",
						onActivated = closeDialog
					}
				},
				onDismiss = closeDialog
			})
			RuntimeHost.showSheet(MockBottomSheetSheetRoutesModule.Routes.MockBottomSheet)
			RuntimeHost.showSnackbar(config)
		end
	}
end
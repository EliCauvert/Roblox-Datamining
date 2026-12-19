local Parent = script:FindFirstAncestor("MockQueuedTransitions").Parent
local CreateChildrenModule = require(Parent.MarginFixture.createChildren)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost

return function(p1)
	-- upvalues: CreateChildrenModule (copy), GetRuntimeHostFunction (copy)
	local ChildrenModule = CreateChildrenModule(p1)
	
	return {
		marginPopover = ChildrenModule.popover,
		marginMenu = ChildrenModule.menu,
		onTwoDialogs = function()
			-- upvalues: GetRuntimeHostFunction (upval)
			local RuntimeHost = GetRuntimeHostFunction()
			RuntimeHost.showDialog({ route = "MockNonDismissibleDialog" })
			
			for _, Title in { "Second outcome", "Third outcome" } do
				local Callback = nil
				
				local function closeDialog()
					-- upvalues: Callback (ref)
					if Callback then
						Callback()
					end
				end
				
				Callback = RuntimeHost.showDialog({
					body = "It waited for the one before it to resolve.",
					isLocalized = true,
					title = Title,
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
			end
		end
	}
end
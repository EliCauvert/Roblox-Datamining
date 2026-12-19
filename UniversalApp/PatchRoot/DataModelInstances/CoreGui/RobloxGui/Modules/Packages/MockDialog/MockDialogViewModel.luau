local Parent = script:FindFirstAncestor("MockDialog").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)

return function(_)
	-- upvalues: SignalsModule (copy), GetRuntimeHostFunction (copy)
	local NoResultYet, NoResultYet2 = SignalsModule.createSignal("No result yet")
	
	local function onClose()
		-- upvalues: GetRuntimeHostFunction (upval)
		GetRuntimeHostFunction().navigation.goBack()
	end
	
	local list = { { text = "Close", onActivated = onClose } }
	
	return {
		result = NoResultYet,
		onClose = onClose,
		closeActions = function()
			-- upvalues: list (copy)
			return list
		end,
		onConfirmHost = function()
			-- upvalues: NoResultYet2 (copy), GetRuntimeHostFunction (upval)
			local Callback = nil
			
			local function cancel()
				-- upvalues: NoResultYet2 (upval), Callback (ref)
				NoResultYet2("Cancelled")
				
				if Callback then
					Callback()
				end
			end
			
			Callback = GetRuntimeHostFunction().showDialog({
				title = "Confirm the change?",
				body = "A host dialog: no route, no page body. Confirm and Cancel report back to the page that asked.",
				isLocalized = true,
				actions = {
					{
						text = "Confirm",
						variant = "Emphasis",
						onActivated = function()
							-- upvalues: NoResultYet2 (upval), Callback (ref)
							NoResultYet2("Confirmed")
							
							if Callback then
								Callback()
							end
						end
					},
					{
						text = "Cancel",
						variant = "Standard",
						onActivated = cancel
					}
				},
				onDismiss = cancel
			})
		end,
		onOpenAsRoute = function()
			-- upvalues: GetRuntimeHostFunction (upval)
			GetRuntimeHostFunction().showDialog({ route = "MockDialog" })
		end
	}
end
local GetRuntimeHostFunction = require(script:FindFirstAncestor("MockCallOverlayCall").Parent.Host.RuntimeHost).getRuntimeHost

local function noPresentation()
	return nil
end

return function(p1)
	-- upvalues: noPresentation (copy), GetRuntimeHostFunction (copy)
	local Companion = p1.companion
	local List = {}
	p1.scope.onDispose(function()
		-- upvalues: List (copy)
		for _, value in List do
			value()
		end
		table.clear(List)
	end)
	
	return {
		presentation = if Companion then Companion.presentation else noPresentation,
		onExpand = function()
			-- upvalues: Companion (copy)
			if Companion then
				Companion.expand()
			end
		end,
		onCollapse = function()
			-- upvalues: Companion (copy)
			if Companion then
				Companion.collapse()
			end
		end,
		onEndCall = function()
			-- upvalues: Companion (copy)
			if Companion then
				Companion.dismiss()
			end
		end,
		onOpenDialog = function()
			-- upvalues: GetRuntimeHostFunction (upval), List (copy)
			local Callback = nil
			
			local function closeModal()
				-- upvalues: Callback (ref)
				if Callback then
					Callback()
				end
			end
			
			Callback = GetRuntimeHostFunction().showDialog({
				title = "A Dialog from the CallOverlay",
				body = "It draws above the CallOverlay; closing it returns focus there.",
				isLocalized = true,
				isAppWide = true,
				actions = {
					{
						text = "Confirm",
						variant = "Emphasis",
						onActivated = closeModal
					},
					{
						text = "Cancel",
						variant = "Standard",
						onActivated = closeModal
					}
				},
				onDismiss = closeModal
			})
			table.insert(List, closeModal)
		end
	}
end
local Parent = script:FindFirstAncestor("MockCallOverlay").Parent
local CreateChildrenModule = require(Parent.MarginFixture.createChildren)
local GetFunction = require(Parent.AppShell.transientRequestsOf).get
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost

return function(p1)
	-- upvalues: GetFunction (copy), GetRuntimeHostFunction (copy), CreateChildrenModule (copy)
	local List = {}
	p1.scope.onDispose(function()
		-- upvalues: List (copy)
		for _, value in List do
			value()
		end
		table.clear(List)
	end)
	
	local function showCall()
		-- upvalues: GetFunction (upval), GetRuntimeHostFunction (upval), List (copy)
		local GetResult = GetFunction(GetRuntimeHostFunction())
		
		if GetResult ~= nil and GetResult.appCompanion(false) == nil then
			table.insert(List, GetResult.showCompanion("MockCallOverlayCall"))
			
			return
		end
	end
	
	local ChildrenModule = CreateChildrenModule(p1)
	
	return {
		marginPopover = ChildrenModule.popover,
		marginMenu = ChildrenModule.menu,
		onShowCallOverlay = showCall,
		onShowDialogOverCallOverlay = function()
			-- upvalues: GetFunction (upval), GetRuntimeHostFunction (upval), List (copy)
			local GetResult = GetFunction(GetRuntimeHostFunction())
			
			if GetResult ~= nil and GetResult.appCompanion(false) == nil then
				table.insert(List, GetResult.showCompanion("MockCallOverlayCall"))
			end
			local Callback = nil
			
			local function closeModal()
				-- upvalues: Callback (ref)
				if Callback then
					Callback()
				end
			end
			
			Callback = GetRuntimeHostFunction().showDialog({
				title = "A Dialog over the CallOverlay",
				body = "The Dialog and its scrim draw above the CallOverlay.",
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
local Parent = script:FindFirstAncestor("Components").Parent.Parent
local CloseParentControllerOnDisposeModule = require(Parent.PageRuntime.closeParentControllerOnDispose)
local CreateTetheredRevealModule = require(Parent.PageRuntime.createTetheredReveal)

return function(p1)
	-- upvalues: CloseParentControllerOnDisposeModule (copy), CreateTetheredRevealModule (copy)
	local Popover = p1.peekInputs().popover
	local Popover1 = if Popover == nil then p1.tethered("popover", {
		onOpenChanged = function(p2)
			-- upvalues: p1 (copy)
			local OnOpenChangedFunction: (any) -> () = p1.peekInputs().onOpenChanged
			
			if OnOpenChangedFunction then
				OnOpenChangedFunction(p2)
			end
		end
	}) else Popover
	
	if Popover ~= nil then
		CloseParentControllerOnDisposeModule(p1.scope, Popover1)
	end
	return {
		isOpen = Popover1.isOpen,
		onToggle = Popover1.toggle,
		onClose = Popover1.close,
		onTetheredRef = CreateTetheredRevealModule(p1.scope, Popover1)
	}
end
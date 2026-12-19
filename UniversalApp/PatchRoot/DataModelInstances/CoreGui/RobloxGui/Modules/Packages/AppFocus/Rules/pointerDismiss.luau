local OnLastInputPointerPressModule = require(script.Parent.Parent.onLastInputPointerPress)

return {
	start = function(p1)
		-- upvalues: OnLastInputPointerPressModule (copy)
		return OnLastInputPointerPressModule(function()
			-- upvalues: p1 (copy)
			if p1.inputStore.getPreferredInput(false) ~= "Directional" then
				p1.clearSelection()
				
				for i in table.clone(p1.pointerDismissedListeners) do
					i()
				end
			end
		end)
	end
}
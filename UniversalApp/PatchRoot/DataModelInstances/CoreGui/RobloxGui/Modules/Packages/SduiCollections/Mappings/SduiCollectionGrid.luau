local _ = script:FindFirstAncestor("SduiCollections").Parent

return table.freeze({
	nestedChildProps = function(p1)
		return table.freeze({
			focusNavActionsComponent = table.freeze({
				guiObject = function(p2)
					-- upvalues: p1 (copy)
					local ComponentResult = p1.component(p2)
					
					return if ComponentResult then ComponentResult.containerFrame(p2) else nil
				end
			})
		})
	end
})
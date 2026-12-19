local _ = script:FindFirstAncestor("SduiCollections").Parent

local function noSideMargin(): number
	return 0
end

return table.freeze({
	nestedChildProps = function(p1)
		-- upvalues: noSideMargin (copy)
		return table.freeze({
			headerComponent = table.freeze({
				sideMargin = noSideMargin,
				startRow = function(p2)
					-- upvalues: p1 (copy)
					return p1.props(p2).startRow
				end,
				index = function(p2)
					-- upvalues: p1 (copy)
					return p1.props(p2).index
				end
			}),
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
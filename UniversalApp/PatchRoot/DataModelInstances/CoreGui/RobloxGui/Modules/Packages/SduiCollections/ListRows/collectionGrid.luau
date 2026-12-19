local _ = script:FindFirstAncestor("SduiCollections").Parent

return function(_, _, _, p1, p2)
	local Node = p1.view.node
	local ComponentResult = if Node == nil then nil else Node.component(p2)
	local RowsResult = if ComponentResult == nil then nil else ComponentResult.rows(p2)
	
	if Node == nil or ComponentResult == nil or RowsResult == nil then
		return {
			rows = {
				{
					key = p1.key,
					kind = p1.kind,
					estimatedHeight = p1.estimatedHeight,
					spacingBefore = p1.spacingBefore,
					placeholder = p1.placeholder,
					zIndex = p1.zIndex,
					view = { band = nil, viewModel = nil }
				}
			}
		}
	end
	if ComponentResult.children(p2) ~= nil or ComponentResult.focusNavActions(p2) ~= nil then
		return {
			rows = {
				{
					kind = "node",
					key = p1.key,
					estimatedHeight = p1.estimatedHeight,
					spacingBefore = p1.spacingBefore,
					placeholder = p1.placeholder,
					zIndex = p1.zIndex,
					view = { band = nil, viewModel = Node }
				}
			}
		}
	end
	local Rows = {}
	
	for _, value in RowsResult do
		Rows[#Rows + 1] = {
			key = value.key,
			kind = value.kind,
			estimatedHeight = value.estimatedHeight,
			spacingBefore = value.gapBefore,
			view = value.view
		}
	end
	return { rows = Rows }
end
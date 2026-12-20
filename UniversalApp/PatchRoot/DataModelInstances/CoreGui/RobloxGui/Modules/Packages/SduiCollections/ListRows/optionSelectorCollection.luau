local GetSduiListRowsRegistryModule = require(script:FindFirstAncestor("SduiCollections").Parent.SduiPage.List.getSduiListRowsRegistry)

return function(p1, p2, p3, p4, p5)
	-- upvalues: GetSduiListRowsRegistryModule (copy)
	local Node = p4.view.node
	local ComponentResult = if Node then Node.component(p5) else nil
	
	if ComponentResult == nil then
		return {
			rows = {
				{
					key = p4.key,
					kind = p4.kind,
					estimatedHeight = p4.estimatedHeight,
					spacingBefore = p4.spacingBefore,
					placeholder = p4.placeholder,
					zIndex = p4.zIndex,
					view = { band = nil, viewModel = nil }
				}
			}
		}
	end
	local OptionRowResult = ComponentResult.optionRow(p5)
	local Rows = {
		{
			key = "options",
			kind = "optionRow",
			estimatedHeight = if OptionRowResult.header(p5) == nil and (ComponentResult.title(p5) or "") == "" then OptionRowResult.itemHeight(p5) else nil,
			spacingBefore = p4.spacingBefore,
			view = { band = nil, viewModel = OptionRowResult }
		}
	}
	local Collection = ComponentResult.getCollection(p5)
	
	if Collection == nil then
		return { rows = Rows }
	end
	local GetResult = GetSduiListRowsRegistryModule().get(Collection.componentType)
	
	if GetResult == nil then
		return { rows = Rows }
	end
	local Copy = table.clone(p4.view)
	Copy.node = Collection
	local config = {
		key = "collection",
		kind = p4.kind,
		estimatedHeight = p4.estimatedHeight,
		spacingBefore = p4.spacingBefore,
		placeholder = p4.placeholder,
		zIndex = p4.zIndex,
		view = Copy
	}
	local PaddingBetweenOptionSelectorAndCollectionResult = ComponentResult.paddingBetweenOptionSelectorAndCollection(p5)
	
	for _, row in GetResult(p1, p2, p3, config, p5).rows do
		if row.kind ~= "sduiFeedRow" then
			Rows[#Rows + 1] = {
				key = row.key,
				kind = row.kind,
				estimatedHeight = row.estimatedHeight,
				spacingBefore = if #Rows == 1 then (row.spacingBefore or 0) + PaddingBetweenOptionSelectorAndCollectionResult else row.spacingBefore,
				placeholder = row.placeholder,
				zIndex = row.zIndex,
				view = row.view
			}
		end
	end
	return { rows = Rows }
end
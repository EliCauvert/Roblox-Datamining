local FunnelStateStoreModule = require(script.Parent.Generated.StateStores.FunnelStateStore)

return function(List)
	-- upvalues: FunnelStateStoreModule (copy)
	local List1 = {}
	
	if List == nil then
		return List1
	end
	local FlowIdsForFunction = FunnelStateStoreModule.get().flowIdsFor
	
	for i, value in List do
		if typeof(value) == "table" then
			local Items = value.items
			
			if typeof(Items) == "table" then
				for i1, item in Items do
					if typeof(item) == "table" then
						local Kind = if typeof(item.kind) == "table" then item.kind else nil
						local Value = if Kind then Kind.value else nil
						local Layout = item.layout
						
						if typeof(Value) == "table" and typeof(Layout) == "table" and (Layout.colSpan or (Layout.col_span or 1)) == 1 and (Layout.rowSpan or (Layout.row_span or 1)) == 2 then
							local FlowIdsForResult, FlowIdsForResult2, FlowIdsForResult3 = FlowIdsForFunction(i, i1, Value, if Kind then Kind.type else nil)
							table.insert(List1, {
								oneByTwoTileFlowId = FlowIdsForResult,
								contentType = FlowIdsForResult3,
								adId = FlowIdsForResult2,
								alignmentType = Layout.alignmentType or Layout.alignment_type
							})
						end
					end
				end
			end
		end
	end
	return List1
end
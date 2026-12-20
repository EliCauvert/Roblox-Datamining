local _ = script:FindFirstAncestor("Components").Parent.Parent

return function(p1)
	local ItemConfigsFunction = p1.itemConfigs
	local v1 = nil
	local v2 = nil
	local v3 = nil
	local v4 = nil
	
	return {
		rowSpanOf = function(p2)
			-- upvalues: ItemConfigsFunction (copy), v2 (ref), v1 (ref)
			local ItemConfigsResult = ItemConfigsFunction(p2)
			
			if v2 == nil or v1 ~= ItemConfigsResult then
				v1 = ItemConfigsResult
				
				v2 = function(p3)
					-- upvalues: ItemConfigsResult (copy)
					local ItemConfigsResultEntry = ItemConfigsResult[p3]
					local SpanOverride = if ItemConfigsResultEntry then ItemConfigsResultEntry.spanOverride else nil
					
					return SpanOverride and SpanOverride.rowSpan or 1
				end
			end
			return v2
		end,
		spanOf = function(p2)
			-- upvalues: ItemConfigsFunction (copy), v4 (ref), v3 (ref)
			local ItemConfigsResult = ItemConfigsFunction(p2)
			
			if v4 == nil or v3 ~= ItemConfigsResult then
				v3 = ItemConfigsResult
				
				v4 = function(p3)
					-- upvalues: ItemConfigsResult (copy)
					local ItemConfigsResultEntry = ItemConfigsResult[p3]
					
					return if ItemConfigsResultEntry then ItemConfigsResultEntry.spanOverride else nil
				end
			end
			return v4
		end
	}
end
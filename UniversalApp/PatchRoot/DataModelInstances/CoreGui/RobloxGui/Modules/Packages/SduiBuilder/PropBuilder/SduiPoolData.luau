local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local PoolItemHooksModule = require(SduiBuilder.PoolItemHooks)
local t = {}

return {
	normalizePoolData = function(List)
		-- upvalues: t (copy), PoolItemHooksModule (copy)
		if List == nil or next(List) == nil then
			return nil
		end
		local t1 = {}
		local ListHooksResult = nil
		
		for PoolId, value in List do
			local Items = {}
			local t2 = {}
			local Flag = false
			local t3 = {}
			local Flag1 = false
			local Items1 = value.items
			
			if typeof(Items1) == "table" then
				for Index, value1 in Items1 do
					if typeof(value1) == "table" then
						local Kind = value1.kind
						local Kind1 = if typeof(Kind) == "table" then Kind else t
						local Value = Kind1.value
						
						if typeof(Value) == "table" then
							Items[Index] = Value
						end
						local Layout = value1.layout
						
						if typeof(Layout) == "table" then
							local ColSpan = Layout.colSpan or Layout.col_span
							local RowSpan = Layout.rowSpan or Layout.row_span
							local AlignmentType = Layout.alignmentType or Layout.alignment_type
							local Number: number? = tonumber(Layout.minRowPadding or Layout.min_row_padding)
							
							if if ColSpan == nil then if RowSpan == nil then if AlignmentType == nil then Number ~= nil and Number > 0 else AlignmentType ~= "" or Number ~= nil and Number > 0 else RowSpan ~= 1 or (if AlignmentType == nil then Number ~= nil and Number > 0 else AlignmentType ~= "" or Number ~= nil and Number > 0) else ColSpan ~= 1 or (if RowSpan == nil then if AlignmentType == nil then Number ~= nil and Number > 0 else AlignmentType ~= "" or Number ~= nil and Number > 0 else RowSpan ~= 1 or (if AlignmentType == nil then Number ~= nil and Number > 0 else AlignmentType ~= "" or Number ~= nil and Number > 0)) then
								t2[Index] = {
									colSpan = ColSpan,
									rowSpan = RowSpan,
									alignmentType = AlignmentType,
									minRowPadding = Number
								}
								Flag = true
								
								if typeof(Value) == "table" then
									if ListHooksResult == nil then
										ListHooksResult = PoolItemHooksModule.listHooks()
									end
									local TrackResult, TrackResult2 = PoolItemHooksModule.track(ListHooksResult, Value, {
										poolId = PoolId,
										index = Index,
										kindType = if typeof(Kind1.type) == "string" then Kind1.type else nil,
										layout = t2[Index]
									})
									
									if TrackResult2 ~= nil then
										Items[Index] = TrackResult
										t3[Index] = TrackResult2
										Flag1 = true
									end
								end
							end
						end
					end
				end
			end
			local CollectionItemSize = value.collection_item_size
			t1[PoolId] = {
				items = Items,
				layouts = if Flag then t2 else nil,
				tracked = if Flag1 then t3 else nil,
				collectionItemSize = if typeof(CollectionItemSize) == "string" and CollectionItemSize ~= "" then CollectionItemSize else nil
			}
		end
		return t1
	end
}
local _ = script:FindFirstAncestor("SponsoredTile").Parent
local FunnelStateStoreModule = require(script.Parent.Generated.StateStores.FunnelStateStore)

local function funnelFields(p1, p2)
	local OneByTwoTileFlowId = p1.oneByTwoTileFlowId
	
	if typeof(OneByTwoTileFlowId) == "string" then
		local ContentType = p1.contentType
		local AdId = p1.adId
		
		return {
			componentType = "OneByTwoTile",
			isSdui = true,
			oneByTwoTileFlowId = OneByTwoTileFlowId,
			contentType = if typeof(ContentType) == "string" then ContentType else nil,
			adId = if typeof(AdId) == "string" then AdId else nil,
			gridRow = if p2 then p2.gridRow else nil,
			gridCol = if p2 then p2.gridCol else nil
		}
	else
		return nil
	end
end

return function()
	-- upvalues: FunnelStateStoreModule (copy), funnelFields (copy)
	local FlowIdsForFunction = FunnelStateStoreModule.get().flowIdsFor
	
	return {
		name = "OneByTwoTile",
		onNormalize = function(Tbl, p1)
			-- upvalues: FlowIdsForFunction (copy)
			if (p1.layout.colSpan or 1) ~= 1 or (p1.layout.rowSpan or 1) ~= 2 then
				return nil
			end
			local FlowIdsForResult, FlowIdsForResult2, FlowIdsForResult3 = FlowIdsForFunction(p1.poolId, p1.index, Tbl, p1.kindType)
			local Copy = table.clone(Tbl)
			Copy.oneByTwoTileFlowId = FlowIdsForResult
			
			if FlowIdsForResult2 ~= nil then
				Copy.adId = FlowIdsForResult2
			end
			if FlowIdsForResult3 ~= nil then
				Copy.contentType = FlowIdsForResult3
			end
			return Copy
		end,
		onPlaced = function(p1, p2, p3)
			-- upvalues: FunnelStateStoreModule (upval), funnelFields (upval)
			local Listener = FunnelStateStoreModule.get().getListener(false)
			local FunnelFieldsResult = funnelFields(p1, p2)
			
			if Listener ~= nil and Listener.onPlaced ~= nil and FunnelFieldsResult ~= nil then
				Listener.onPlaced(FunnelFieldsResult, p3)
			end
		end,
		onSkipped = function(p1, p2)
			-- upvalues: FunnelStateStoreModule (upval), funnelFields (upval)
			local Listener = FunnelStateStoreModule.get().getListener(false)
			local FunnelFieldsResult = funnelFields(p1, nil)
			
			if Listener ~= nil and Listener.onSkipped ~= nil and FunnelFieldsResult ~= nil then
				Listener.onSkipped(FunnelFieldsResult, p2)
			end
		end
	}
end
local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local SduiTileHoldModule = require(Parent.SduiSharedContent.sduiTileHold)

return table.freeze({
	holdActionConfig = function(HoldActionConfig, p1)
		-- upvalues: SduiTileHoldModule (copy)
		return SduiTileHoldModule.holdActionConfig(HoldActionConfig.props(p1).holdActionConfig)
	end,
	onHoldCompleted = function(HoldActionConfig, p1)
		-- upvalues: SduiTileHoldModule (copy)
		return SduiTileHoldModule.onHoldCompleted(HoldActionConfig.props(p1).holdActionConfig)
	end,
	imagePadding = function(p1, p2)
		-- upvalues: GetStoreModule (copy)
		local ImagePadding = p1.props(p2).imagePadding
		
		return if ImagePadding == nil then GetStoreModule().getTokens(p2).Padding.Medium else ImagePadding
	end,
	imageCornerRadius = function(p1, p2)
		local ImageCornerRadius = p1.props(p2).imageCornerRadius
		
		return if ImageCornerRadius == nil then 1000 else ImageCornerRadius
	end,
	isContained = function(p1, p2)
		local IsContained = p1.props(p2).isContained
		
		return IsContained == nil or IsContained
	end
})
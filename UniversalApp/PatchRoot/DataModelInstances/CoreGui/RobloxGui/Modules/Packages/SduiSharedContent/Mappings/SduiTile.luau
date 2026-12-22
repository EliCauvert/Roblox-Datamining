local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local _ = SduiSharedContent.Parent
local SduiTileHoldModule = require(SduiSharedContent.sduiTileHold)

return table.freeze({
	holdActionConfig = function(HoldActionConfig, p1)
		-- upvalues: SduiTileHoldModule (copy)
		return SduiTileHoldModule.holdActionConfig(HoldActionConfig.props(p1).holdActionConfig)
	end,
	onHoldCompleted = function(HoldActionConfig, p1)
		-- upvalues: SduiTileHoldModule (copy)
		return SduiTileHoldModule.onHoldCompleted(HoldActionConfig.props(p1).holdActionConfig)
	end
})
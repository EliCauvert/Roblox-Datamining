local TransientTierModule = require(script:FindFirstAncestor("Foundation").Enums.TransientTier)
local SpatialSpecModule = require(script.Parent.spatialSpec)

local function resolveTethered(TetheredTooltip, p1)
	-- upvalues: TransientTierModule (copy), SpatialSpecModule (copy)
	if p1 == nil then
		return if TetheredTooltip == TransientTierModule.TetheredTooltip then SpatialSpecModule.ROOT_CONTEXT.tooltipStart else SpatialSpecModule.ROOT_CONTEXT.popoverStart
	else
		local Context = p1.context
		local IsTierMatch = p1.tier == TransientTierModule.TetheredPopover
		
		return if p1.tier == TransientTierModule.TetheredTooltip or IsTierMatch and Context.tooltipStart <= p1.zIndex then math.min(p1.zIndex + 1, Context.tooltipFinish) elseif TetheredTooltip == TransientTierModule.TetheredTooltip then Context.tooltipStart elseif IsTierMatch then math.min(p1.zIndex + 1, Context.popoverFinish) else Context.popoverStart
	end
end

return function(Tier, p1, p2)
	-- upvalues: SpatialSpecModule (copy), resolveTethered (copy)
	if SpatialSpecModule.isTethered(Tier) then
		return {
			tier = Tier,
			zIndex = resolveTethered(Tier, p2),
			context = if p2 then p2.context else SpatialSpecModule.ROOT_CONTEXT
		}
	else
		local SlotZIndex = SpatialSpecModule.getSlotZIndex(Tier, p1)
		
		return {
			tier = Tier,
			zIndex = SlotZIndex,
			context = SpatialSpecModule.getSlotContext(SlotZIndex)
		}
	end
end
local Foundation = script:FindFirstAncestor("Foundation")
local AffixedEdgeModule = require(Foundation.Enums.AffixedEdge)
local ElevationLayerModule = require(Foundation.Enums.ElevationLayer)
local TransientRegionModule = require(Foundation.Enums.TransientRegion)
local TransientTierModule = require(Foundation.Enums.TransientTier)
local config = {
	[TransientTierModule.TetheredPopover] = {
		start = 100,
		finish = 499,
		region = TransientRegionModule.Tethered
	},
	[TransientTierModule.TetheredTooltip] = {
		start = 500,
		finish = 999,
		region = TransientRegionModule.Tethered
	},
	[TransientTierModule.Companion] = {
		start = 1000,
		finish = 1999,
		region = TransientRegionModule.Companion
	},
	[TransientTierModule.EdgeDrawer] = {
		start = 2000,
		finish = 2999,
		region = TransientRegionModule.Edge
	},
	[TransientTierModule.EdgeSheet] = {
		start = 3000,
		finish = 3999,
		region = TransientRegionModule.Edge
	},
	[TransientTierModule.CentralCenterSheet] = {
		start = 4000,
		finish = 4999,
		region = TransientRegionModule.Central
	},
	[TransientTierModule.CentralDialog] = {
		start = 5000,
		finish = 5999,
		region = TransientRegionModule.Central
	},
	[TransientTierModule.PeripheralSnackbar] = {
		start = 6000,
		finish = 6999,
		region = TransientRegionModule.Peripheral
	},
	[TransientTierModule.PeripheralNotification] = {
		start = 7000,
		finish = 7999,
		region = TransientRegionModule.Peripheral
	}
}

return {
	SLOT_STRIDE = 100,
	AFFIXED_ORDER = table.freeze({ Chrome = 0, Floating = 1 }),
	AFFIXED_ZINDEX = {
		[AffixedEdgeModule.Top] = 10,
		[AffixedEdgeModule.Start] = 20,
		[AffixedEdgeModule.End] = 20,
		[AffixedEdgeModule.Bottom] = 30
	},
	NO_INSETS = table.freeze({ top = 0, bottom = 0, left = 0, right = 0 }),
	TIERS = config,
	ROOT_CONTEXT = table.freeze({
		popoverStart = config[TransientTierModule.TetheredPopover].start,
		popoverFinish = config[TransientTierModule.TetheredPopover].finish,
		tooltipStart = config[TransientTierModule.TetheredTooltip].start,
		tooltipFinish = config[TransientTierModule.TetheredTooltip].finish
	}),
	TIER_FOR_LAYER = {
		[ElevationLayerModule.Popover] = TransientTierModule.TetheredPopover,
		[ElevationLayerModule.Drawer] = TransientTierModule.EdgeDrawer,
		[ElevationLayerModule.Sheet] = TransientTierModule.EdgeSheet,
		[ElevationLayerModule.Dialog] = TransientTierModule.CentralDialog,
		[ElevationLayerModule.Notification] = TransientTierModule.PeripheralNotification
	},
	isTethered = function(p1): boolean
		-- upvalues: config (copy), TransientRegionModule (copy)
		return config[p1].region == TransientRegionModule.Tethered
	end,
	getSlotCount = function(p1): number
		-- upvalues: config (copy)
		local Entry = config[p1]
		
		return (math.floor((Entry.finish - Entry.start + 1) / 100))
	end,
	getSlotZIndex = function(p1, p2: number): number
		-- upvalues: config (copy)
		return config[p1].start + p2 * 100
	end,
	getSlotContext = function(p1: number)
		return {
			popoverStart = p1 + 1,
			popoverFinish = p1 + 50 - 1,
			tooltipStart = p1 + 50,
			tooltipFinish = p1 + 100 - 1
		}
	end
}
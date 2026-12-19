local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local PlatformFlagsModule = require(Parent.PlatformFlags.PlatformFlags)
local WholePixelsModule = require(Parent.LayoutCore.wholePixels)

local function _(p1)
	-- upvalues: PlatformFlagsModule (copy), WholePixelsModule (copy)
	return if PlatformFlagsModule.FFlagFoundationHeaderBarSlotSizing then 0 else WholePixelsModule(p1.Gap.Small)
end

local config = {
	frame = function(p1: number, p2, p3: number, p4, p5): number
		-- upvalues: WholePixelsModule (copy)
		if p2 == "none" then
			return p1
		else
			local Largest = math.max(0, WholePixelsModule(p4) - WholePixelsModule(p5.Padding.Medium))
			
			return math.min(p1, p3) - Largest - (Largest - WholePixelsModule(p5.Size.Size_100))
		end
	end,
	trailingInset = function(p1: number, p2, p3: number, p4, p5)
		-- upvalues: WholePixelsModule (copy)
		local WholePixelsModuleResult = WholePixelsModule(p5.Padding.Medium)
		
		return if p2 == "none" then WholePixelsModuleResult else (p1 - math.min(p1, p3)) / 2 + math.max(0, WholePixelsModule(p4) - WholePixelsModuleResult) - WholePixelsModule(p5.Size.Size_100) + WholePixelsModuleResult
	end,
	rowLeading = function(p1: number, p2, p3: number, p4, p5)
		-- upvalues: WholePixelsModule (copy), PlatformFlagsModule (copy)
		local NewWholePixelsModuleResult = WholePixelsModule(p5.Padding.Medium) + (if PlatformFlagsModule.FFlagFoundationHeaderBarSlotSizing then 0 else WholePixelsModule(p5.Gap.Small))
		
		return if p2 == "none" then NewWholePixelsModuleResult else (p1 - math.min(p1, p3)) / 2 + math.max(0, WholePixelsModule(p4) - WholePixelsModule(p5.Padding.Medium)) + NewWholePixelsModuleResult
	end,
	contentInset = function(p1)
		-- upvalues: PlatformFlagsModule (copy), WholePixelsModule (copy)
		return if PlatformFlagsModule.FFlagFoundationHeaderBarSlotSizing then 0 else WholePixelsModule(p1.Padding.Medium)
	end,
	fieldHeight = function(p1)
		-- upvalues: WholePixelsModule (copy)
		return WholePixelsModule(p1.Size.Size_1000)
	end,
	leadingRowField = function(p1, p2)
		-- upvalues: WholePixelsModule (copy), PlatformFlagsModule (copy)
		local WholePixelsModuleResult = WholePixelsModule(p2.Padding.Medium)
		local WholePixelsModuleResult1 = WholePixelsModule(p2.Size.Size_1000)
		
		if PlatformFlagsModule.FFlagFoundationHeaderBarSlotSizing then
			WholePixelsModuleResult1 -= WholePixelsModule(p2.Size.Size_200)
		end
		local NewWholePixelsModuleResult = WholePixelsModuleResult + WholePixelsModuleResult1 + WholePixelsModule(p2.Gap.Small)
		
		return {
			left = NewWholePixelsModuleResult,
			width = math.max(0, p1 - NewWholePixelsModuleResult - WholePixelsModuleResult)
		}
	end,
	row = function(p1, p2)
		-- upvalues: WholePixelsModule (copy), PlatformFlagsModule (copy)
		return p1 - 2 * WholePixelsModule(p2.Padding.Medium) - (if PlatformFlagsModule.FFlagFoundationHeaderBarSlotSizing then 0 else WholePixelsModule(p2.Gap.Small)) * 2
	end,
	slotGap = function(p1)
		-- upvalues: PlatformFlagsModule (copy), WholePixelsModule (copy)
		return if PlatformFlagsModule.FFlagFoundationHeaderBarSlotSizing then WholePixelsModule(p1.Gap.Small) else 0
	end
}

function config.contentGap(p1)
	-- upvalues: config (copy), PlatformFlagsModule (copy), WholePixelsModule (copy)
	return config.slotGap(p1) + (if PlatformFlagsModule.FFlagFoundationHeaderBarSlotSizing then 0 else WholePixelsModule(p1.Gap.Small))
end

function config.iconButton(p1)
	-- upvalues: WholePixelsModule (copy)
	return WholePixelsModule(p1.Size.Size_1000)
end

function config.iconRun(p1: number, p2)
	-- upvalues: WholePixelsModule (copy)
	return if p1 == 0 then 0 else p1 * WholePixelsModule(p2.Size.Size_1000) + (p1 - 1) * WholePixelsModule(p2.Gap.Small)
end

function config.titleTypography(p1, p2)
	return if p1 then p2.Typography.HeadingSmall else p2.Typography.HeadingLarge
end

function config.leadingGap(p1)
	-- upvalues: WholePixelsModule (copy)
	return WholePixelsModule(p1.Gap.Small)
end

function config.trailingGap(p1)
	-- upvalues: WholePixelsModule (copy)
	return WholePixelsModule(p1.Gap.XSmall)
end

function config.slotGeometry(p1)
	-- upvalues: config (copy)
	local SlotGapResult = config.slotGap(p1)
	
	local function _(p2: number): number
		-- upvalues: SlotGapResult (copy)
		return if p2 > 0 then p2 + SlotGapResult else 0
	end
	
	return table.freeze({
		gaps = table.freeze({
			center = 0,
			leading = config.leadingGap(p1),
			trailing = config.trailingGap(p1)
		}),
		required = function(p2: number, p3: number, p4: number): number
			-- upvalues: SlotGapResult (copy)
			return if p3 > 0 then p3 + math.max(if p2 > 0 then p2 + SlotGapResult else 0, if p4 > 0 then p4 + SlotGapResult else 0) * 2 else (if p2 > 0 then p2 + SlotGapResult else 0) + p4
		end,
		room = function(p2, p3: number, p4: number): number
			-- upvalues: SlotGapResult (copy)
			return p2 - math.max(if p3 > 0 then p3 + SlotGapResult else 0, if p4 > 0 then p4 + SlotGapResult else 0) * 2
		end,
		trailingRoom = function(p2: number, p3: number, p4: number): number
			-- upvalues: SlotGapResult (copy)
			return if p4 > 0 then math.max(0, (p2 - p4) / 2 - SlotGapResult) else p2 - (if p3 > 0 then p3 + SlotGapResult else 0)
		end
	})
end

return table.freeze(config)
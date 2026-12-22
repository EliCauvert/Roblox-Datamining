local WholePixelsModule = require(script:FindFirstAncestor("AppShell").Parent.LayoutCore.wholePixels)
local config = {
	Medium = { TARGET_WIDTH = 0.4, MIN = 360, MAX = 440 },
	Large = { TARGET_WIDTH = 0.5, MIN = 440, MAX = 640 }
}

local function _(p1, p2)
	return if p2 == "Small" then 320 elseif p2 == "Large" then p1.sheetWidthLarge else p1.sheetWidthMedium
end

local _ = function(p1)
	return if p1 == "Small" or p1 == "Large" then p1 else "Medium"
end

local function responsiveDialogSize(X, Medium, Tokens, TransientWidths)
	local v1 = (if Medium == "Small" then Tokens.Padding.Large else Tokens.Padding.XLarge) * 2
	local Scale = Tokens.Config.UI.Scale
	
	return if X <= TransientWidths.sheetWidthMedium * Scale + v1 and Medium ~= "Small" then "Small" elseif X <= TransientWidths.sheetWidthLarge * Scale + v1 and Medium == "Large" then "Medium" else Medium
end

local _ = function(p1)
	return p1.viewport.X
end

local function sheetBody(p1, X)
	-- upvalues: WholePixelsModule (copy)
	local Padding = p1.tokens.Padding
	
	return WholePixelsModule(X - 2 * (WholePixelsModule(Padding.Small) + WholePixelsModule(Padding.Medium)))
end

return {
	sheet = function(p1, p2)
		-- upvalues: sheetBody (copy), WholePixelsModule (copy), config (copy)
		local Tokens = p1.tokens
		local Scale = Tokens.Config.UI.Scale
		local Size = p2.size
		local Size1 = if Size == "Small" or Size == "Large" then Size else "Medium"
		
		if p1.displaySize == Enum.DisplaySize.Small and not (p1.viewport.Y < p1.viewport.X) then
			return sheetBody(p1, p1.viewport.X)
		elseif p2.preferCenterSheet == true then
			local TransientWidths = p1.transientWidths
			
			return sheetBody(p1, math.min(p1.viewport.X, (if Size1 == "Small" then 320 elseif Size1 == "Large" then TransientWidths.sheetWidthLarge else TransientWidths.sheetWidthMedium) * Scale) - 2 * WholePixelsModule(Tokens.Padding.Medium))
		else
			local Entry = config[if Size1 == "Small" then "Medium" else Size1]
			
			return sheetBody(p1, WholePixelsModule((math.clamp(p1.viewport.X * Entry.TARGET_WIDTH, Entry.MIN * Scale, Entry.MAX * Scale))))
		end
	end,
	isBottomSheet = function(p3): boolean
		return p3.displaySize == Enum.DisplaySize.Small and not (p3.viewport.Y < p3.viewport.X)
	end,
	dialog = function(p3, p4)
		-- upvalues: responsiveDialogSize (copy), WholePixelsModule (copy)
		local Tokens = p3.tokens
		local X: number = p3.viewport.X
		local Size = p4.size
		local ResponsiveDialogSizeResult = responsiveDialogSize(X, if Size == "Small" or Size == "Large" then Size else "Medium", Tokens, p3.transientWidths)
		local TransientWidths = p3.transientWidths
		
		return WholePixelsModule(math.min(X, (if ResponsiveDialogSizeResult == "Small" then 320 elseif ResponsiveDialogSizeResult == "Large" then TransientWidths.sheetWidthLarge else TransientWidths.sheetWidthMedium) * Tokens.Config.UI.Scale) - 2 * WholePixelsModule(if ResponsiveDialogSizeResult == "Small" then Tokens.Padding.Large else Tokens.Padding.XLarge))
	end,
	drawer = function(p3, p4)
		-- upvalues: WholePixelsModule (copy)
		local Tokens = p3.tokens
		local WholePixelsModuleResult = WholePixelsModule((math.min((if p4 and p4.width then p4.width else p3.transientWidths.drawerWidthMedium) * Tokens.Config.UI.Scale, (math.max(p3.viewport.X - Tokens.Size.Size_1200, 0)))))
		
		return if p4 and p4.layout == "FullBleed" then WholePixelsModuleResult else WholePixelsModuleResult - 2 * WholePixelsModule(Tokens.Padding.Medium)
	end,
	companion = function(p3, p4, p5)
		return if p4 and p5 then p3.viewport.X elseif p4 then 416 else 120
	end
}
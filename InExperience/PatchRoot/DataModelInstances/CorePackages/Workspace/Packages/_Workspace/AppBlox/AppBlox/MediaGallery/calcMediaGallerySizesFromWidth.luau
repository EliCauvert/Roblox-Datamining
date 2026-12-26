-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ImageSet = require(script:FindFirstAncestor("AppBlox").Parent.UIBlox).App.ImageSet
local IconSize = ImageSet.getIconSize(ImageSet.Enum.IconSize.Medium)

function calcMediaGallerySizesFromWidth(XOffset, p1: number, p2)
	-- upvalues: IconSize (copy)
	local XOffset1 = if p2 then XOffset else XOffset - IconSize * 2
	local FlooredXOffset1 = math.floor(XOffset1 / 1.7777777777777777)
	local FlooredXOffset: number = if p2 then math.floor((XOffset - (p1 - 1) * 12) / p1) else math.floor((XOffset - (p1 - 1) * 12 - IconSize * 2) / p1)
	local Floored = math.floor(FlooredXOffset / 1.7777777777777777)
	
	return {
		contentSize = UDim2.fromOffset(XOffset, FlooredXOffset1 + Floored + 24),
		previewSize = UDim2.fromOffset(XOffset1, FlooredXOffset1),
		paginationSize = UDim2.fromOffset(if p2 then XOffset + IconSize * 2 else XOffset, Floored),
		thumbnailSize = UDim2.fromOffset(FlooredXOffset, Floored)
	}
end

return calcMediaGallerySizesFromWidth
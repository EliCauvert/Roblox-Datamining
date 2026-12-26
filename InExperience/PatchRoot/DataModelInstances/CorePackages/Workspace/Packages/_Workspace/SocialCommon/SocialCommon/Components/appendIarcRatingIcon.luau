-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local ReactModule = require(Parent.React)
local Image = require(Parent.Foundation).Image
local Config = { LayoutOrder = 3, tag = "shrink-0" }

return function(Tbl, Image1, p1, YOffset, p2)
	-- upvalues: Config (copy), ReactModule (copy), Image (copy)
	if Image1 == nil or p1 == nil then
		return Tbl
	else
		local p3 = p2 or Config
		local Copy = table.clone(Tbl)
		Copy.IarcRatingIcon = ReactModule.createElement(Image, {
			Name = "IarcRatingIcon",
			BackgroundTransparency = 1,
			Image = Image1,
			Size = UDim2.fromOffset(YOffset * p1, YOffset),
			ScaleType = Enum.ScaleType.Fit,
			AnchorPoint = p3.AnchorPoint,
			Position = p3.Position,
			ZIndex = p3.ZIndex,
			LayoutOrder = p3.LayoutOrder,
			tag = p3.tag
		})
		
		return Copy
	end
end
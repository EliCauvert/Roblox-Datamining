-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Image = FoundationModule.Image
local Skeleton = FoundationModule.Skeleton
local GetRbxThumbFunction = FoundationModule.Utility.getRbxThumb
local UseImageLoadingStateModule = require(MomentsCommon.Hooks.useImageLoadingState)
local MusicThumbnailIconSizeModule = require(MomentsCommon.Enums.MusicThumbnailIconSize)
local Map = {
	[MusicThumbnailIconSizeModule.Small] = 24,
	[MusicThumbnailIconSizeModule.Large] = 40
}
local Map1 = {
	[MusicThumbnailIconSizeModule.Small] = 2,
	[MusicThumbnailIconSizeModule.Large] = 4
}

return function(p1)
	-- upvalues: GetRbxThumbFunction (copy), FoundationModule (copy), UseImageLoadingStateModule (copy), Map (copy), ReactModule (copy), Image (copy), Map1 (copy), Skeleton (copy)
	local RbxThumb = GetRbxThumbFunction(FoundationModule.Enums.ThumbnailType.Asset, p1.assetId)
	local Entry = Map[p1.size]
	
	if UseImageLoadingStateModule(RbxThumb) then
		return ReactModule.createElement(Image, {
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			AnchorPoint = Vector2.new(0.5, 0.5),
			cornerRadius = UDim.new(0, Map1[p1.size]),
			Image = RbxThumb,
			Position = UDim2.fromScale(0.5, 0.5),
			ScaleType = Enum.ScaleType.Fit,
			Size = UDim2.fromOffset(Entry, Entry)
		})
	else
		return ReactModule.createElement(Skeleton, {
			LayoutOrder = 1,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(Entry, Entry)
		})
	end
end
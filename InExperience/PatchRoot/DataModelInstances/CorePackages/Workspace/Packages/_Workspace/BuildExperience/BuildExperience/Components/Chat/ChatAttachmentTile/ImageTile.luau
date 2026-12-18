local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ChatAttachmentTileModule = require(script.Parent.ChatAttachmentTile)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local ImageTile = if FFlagBuildExperienceUseBuildUIModule then require(Parent.BuildUI).ChatUI.ChatAttachmentTile.ImageTile else nil
local TileAspectRatioModule = require(script.Parent.TileAspectRatio)
local Image = FoundationModule.Image

return function(Tile)
	-- upvalues: FFlagBuildExperienceUseBuildUIModule (copy), ReactModule (copy), ImageTile (copy), ChatAttachmentTileModule (copy), TileAspectRatioModule (copy), Image (copy)
	if FFlagBuildExperienceUseBuildUIModule and Tile.image ~= nil then
		return ReactModule.createElement(ImageTile, Tile)
	else
		local TestId = Tile.testId or "ImageTile"
		
		return ReactModule.createElement(ChatAttachmentTileModule, {
			isMedia = true,
			aspectRatio = if Tile.imageAspectRatio == nil then TileAspectRatioModule.Square else TileAspectRatioModule.fit(Tile.imageAspectRatio),
			tile = Tile,
			testId = TestId
		}, {
			Content = ReactModule.createElement(Image, {
				tag = "size-full radius-medium",
				ImageContent = Tile.image,
				ScaleType = Enum.ScaleType.Crop,
				testId = `{TestId}.Image`
			})
		})
	end
end
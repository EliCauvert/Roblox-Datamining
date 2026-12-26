-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CreateImageSetComponentModule = require(script.Parent.createImageSetComponent)
local ImagesResolutionScale = require(script.Parent.Parent.Parent.App.ImageSet.Images).ImagesResolutionScale

return {
	Button = CreateImageSetComponentModule("ImageButton", ImagesResolutionScale),
	Label = CreateImageSetComponentModule("ImageLabel", ImagesResolutionScale)
}
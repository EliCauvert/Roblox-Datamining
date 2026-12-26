-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local FlagsModule = require(script.Flags)
local _ = require(script.ImagesTypes)
local Module = {
	getResolutionScale = require(script.getResolutionScale),
	Images = require(script.Images),
	IconImages_DEPRECATED = if FlagsModule.FoundationImagesLazyDeprecatedIcons then nil else require(script.DeprecatedIconImages),
	Flags = FlagsModule
}

if FlagsModule.FoundationImagesLazyDeprecatedIcons then
	setmetatable(Module, {
		__index = function(p1, p2)
			if p2 == "IconImages_DEPRECATED" then
				local DeprecatedIconImagesModule = require(script.DeprecatedIconImages)
				rawset(p1, p2, DeprecatedIconImagesModule)
				
				return DeprecatedIconImagesModule
			else
				return nil
			end
		end
	})
end
return Module
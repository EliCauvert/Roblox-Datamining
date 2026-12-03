local FlagsModule = require(script.Flags)
local _ = require(script.ImagesTypes)
local FoundationImagesModule = {
	getResolutionScale = require(script.getResolutionScale),
	Images = require(script.Images),
	IconImages_DEPRECATED = if FlagsModule.FoundationImagesLazyDeprecatedIcons then nil else require(script.DeprecatedIconImages),
	Flags = FlagsModule
}

if FlagsModule.FoundationImagesLazyDeprecatedIcons then
	setmetatable(FoundationImagesModule, {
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
return FoundationImagesModule
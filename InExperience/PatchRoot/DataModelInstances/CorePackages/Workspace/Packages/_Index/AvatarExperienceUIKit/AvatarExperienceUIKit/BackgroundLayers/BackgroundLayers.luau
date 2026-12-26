-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local ReactModule = require(Parent.React)
local BackgroundGradientModule = require(script.Parent.BackgroundGradient)
local BackgroundImageModule = require(script.Parent.BackgroundImage)
local FFlagAXBackgroundImageOnLoaded = require(Parent.AvatarExperienceFlags).FFlagAXBackgroundImageOnLoaded

return function(p1)
	-- upvalues: ReactModule (copy), BackgroundGradientModule (copy), BackgroundImageModule (copy), FFlagAXBackgroundImageOnLoaded (copy)
	local Elements = {}
	
	for i, BackgroundLayer in p1.backgroundLayers do
		local ZIndex = (p1.ZIndex or 0) - (#p1.backgroundLayers - i)
		
		if BackgroundLayer.type == "GradientBackground" then
			Elements[`GradientBackground_{i}`] = ReactModule.createElement(BackgroundGradientModule, {
				colorSequence = BackgroundLayer.colorSequence,
				cornerRadius = p1.cornerRadius,
				offset = BackgroundLayer.offset,
				rotation = BackgroundLayer.rotation,
				transparency = BackgroundLayer.transparency,
				ZIndex = ZIndex,
				tag = BackgroundLayer.tag
			})
		elseif BackgroundLayer.type == "ImageBackground" then
			Elements[`ImageBackground_{i}`] = ReactModule.createElement(BackgroundImageModule, {
				anchorPoint = BackgroundLayer.anchorPoint,
				color = BackgroundLayer.color,
				cornerRadius = p1.cornerRadius,
				position = BackgroundLayer.position,
				resourceIdentifier = BackgroundLayer.resourceIdentifier,
				transparency = BackgroundLayer.transparency,
				ZIndex = ZIndex,
				tag = BackgroundLayer.tag,
				scaleType = p1.imageScaleType,
				onLoaded = if FFlagAXBackgroundImageOnLoaded then p1.onImageLoaded else nil
			})
		end
	end
	return ReactModule.createElement(ReactModule.Fragment, nil, Elements)
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("SocialCarousel").Parent
local SocialCarouselContextModule = require(script.Parent.SocialCarouselContext)
local ReactModule = require(Parent.React)

return function()
	-- upvalues: ReactModule (copy), SocialCarouselContextModule (copy)
	return ReactModule.useContext(SocialCarouselContextModule)
end
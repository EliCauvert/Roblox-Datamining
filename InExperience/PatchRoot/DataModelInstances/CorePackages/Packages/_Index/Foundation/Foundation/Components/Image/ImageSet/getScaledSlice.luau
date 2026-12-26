-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Foundation.Components.Types)
local FoundationImagesModule = require(Parent.FoundationImages)

return function(Center: Rect, Scale)
	-- upvalues: FoundationImagesModule (copy)
	local ResolutionScale = FoundationImagesModule.getResolutionScale()
	
	if Center then
		Center = Rect.new(Center.Min * ResolutionScale, Center.Max * ResolutionScale)
		Scale = (Scale or 1) / ResolutionScale
	end
	return { center = Center, scale = Scale }
end
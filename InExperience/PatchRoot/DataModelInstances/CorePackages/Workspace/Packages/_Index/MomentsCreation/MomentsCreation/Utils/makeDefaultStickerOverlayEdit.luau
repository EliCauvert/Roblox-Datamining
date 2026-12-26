-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local ConstantsModule = require(MomentsCreation.Constants)
local _ = require(MomentsCreation.Parent.MomentsTypes)

return function()
	-- upvalues: ConstantsModule (copy)
	return {
		stickerURI = nil,
		rotation = 0,
		scale = 1,
		zIndex = 1,
		position = UDim2.fromScale(0.5, 0.5),
		stickerSize = ConstantsModule.StickerOverlay.DefaultStickerSize
	}
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ConstantsModule = require(script.Parent.Constants)
local DefaultBackgroundAssetId = ConstantsModule.DEFAULT_BACKGROUND_ASSET_IDS[1]
local DefaultBackgroundAssetId1 = ConstantsModule.DEFAULT_BACKGROUND_ASSET_IDS[2]

return {
	getDisplayBackgroundId = function(p1, p2)
		-- upvalues: DefaultBackgroundAssetId (copy), DefaultBackgroundAssetId1 (copy)
		return if p1 and p1 ~= -1 then p1 elseif p2 == "dark" then DefaultBackgroundAssetId else DefaultBackgroundAssetId1
	end
}
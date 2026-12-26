-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local PlusEarlyAccessUpsellBanner = require(Parent.GamePlayButton).PlusEarlyAccessUpsellBanner

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), PlusEarlyAccessUpsellBanner (copy)
	if p1.universeId == nil then
		return nil
	else
		return ReactModule.createElement(PlusEarlyAccessUpsellBanner, { universeId = p1.universeId, LayoutOrder = p1.layoutOrder })
	end
end)
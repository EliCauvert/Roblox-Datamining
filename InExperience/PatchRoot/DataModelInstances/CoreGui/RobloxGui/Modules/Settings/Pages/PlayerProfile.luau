-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactPageFactoryModule = require(game:GetService("CoreGui").RobloxGui.Modules.Settings.ReactPageFactory)
local PlayerProfileContainerModule = require(script.PlayerProfileContainer)

function createPlayerProfilePage()
	-- upvalues: ReactPageFactoryModule (copy), PlayerProfileContainerModule (copy)
	local PlayerProfile = ReactPageFactoryModule:createNewPage("PlayerProfile")
	PlayerProfile:setPage(PlayerProfileContainerModule)
	
	return PlayerProfile
end

return createPlayerProfilePage()
local RobloxGui = game:GetService("CoreGui").RobloxGui
local ReactPageFactoryModule = require(RobloxGui.Modules.Settings.ReactPageFactory)
local FFlagLazyPlayerProfilePageModule = require(RobloxGui.Modules.Settings.Flags.FFlagLazyPlayerProfilePage)
local PlayerProfileContainerModule = if FFlagLazyPlayerProfilePageModule then nil else require(script.PlayerProfileContainer)

function createPlayerProfilePage()
	-- upvalues: ReactPageFactoryModule (copy), FFlagLazyPlayerProfilePageModule (copy), PlayerProfileContainerModule (copy)
	local PlayerProfile = ReactPageFactoryModule:createNewPage("PlayerProfile")
	
	if FFlagLazyPlayerProfilePageModule then
		local CreatePageFunction = PlayerProfile.createPage
		
		function PlayerProfile:createPage(p1)
			-- upvalues: PlayerProfile (copy), CreatePageFunction (copy)
			if not PlayerProfile.page then
				PlayerProfile:setPage(require(script.PlayerProfileContainer))
			end
			return CreatePageFunction(PlayerProfile, p1)
		end
		
		return PlayerProfile
	else
		PlayerProfile:setPage(PlayerProfileContainerModule)
		
		return PlayerProfile
	end
end

return createPlayerProfilePage()
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local RegisterInGameMenuPeoplePageActionsModule = require(script:FindFirstAncestor("InExperienceSideSheet").Utils.registerInGameMenuPeoplePageActions)

return function(p1)
	-- upvalues: RegisterInGameMenuPeoplePageActionsModule (copy)
	RegisterInGameMenuPeoplePageActionsModule.registerOpenPeoplePage(function()
		-- upvalues: p1 (copy)
		local PlayersPage = p1.PlayersPage
		
		if PlayersPage == nil then return end
		if p1:GetVisibility() then
			p1:SwitchToPage(PlayersPage, true, 1)
		else
			p1:SetVisibility(true, false, PlayersPage)
		end
	end)
	RegisterInGameMenuPeoplePageActionsModule.registerClosePeoplePage(function()
		-- upvalues: p1 (copy)
		local PlayersPage = p1.PlayersPage
		local Pages = p1.Pages
		
		if p1:GetVisibility() and PlayersPage ~= nil and Pages ~= nil and Pages.CurrentPage == PlayersPage then
			p1:SetVisibility(false)
		end
	end)
end
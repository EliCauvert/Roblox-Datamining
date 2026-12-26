-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ShareGame = game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame
local Immutable = require(game:GetService("CorePackages").Workspace.Packages.AppCommonLib).Immutable
local ClosePageModule = require(ShareGame.Actions.ClosePage)
local SetSearchAreaActiveModule = require(ShareGame.Actions.SetSearchAreaActive)
local SetSearchTextModule = require(ShareGame.Actions.SetSearchText)
local Config = { SearchAreaActive = false, SearchText = "" }

return function(p1, p2)
	-- upvalues: Config (copy), SetSearchAreaActiveModule (copy), Immutable (copy), SetSearchTextModule (copy), ClosePageModule (copy)
	local p3 = p1 or Config
	
	if p2.type == SetSearchAreaActiveModule.name then
		p3 = Immutable.Set(p3, "SearchAreaActive", p2.isActive)
		
		return p3
	end
	if p2.type == SetSearchTextModule.name then
		p3 = Immutable.Set(p3, "SearchText", p2.searchText)
		
		return p3
	end
	if p2.type == ClosePageModule.name then
		p3 = Config
	end
	return p3
end
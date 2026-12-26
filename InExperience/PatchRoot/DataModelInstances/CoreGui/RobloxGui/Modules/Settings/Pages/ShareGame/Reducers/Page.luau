-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ShareGame = game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame
local Immutable = require(game:GetService("CorePackages").Workspace.Packages.AppCommonLib).Immutable
local ConstantsModule = require(ShareGame.Constants)
local OpenPageModule = require(ShareGame.Actions.OpenPage)
local ClosePageModule = require(ShareGame.Actions.ClosePage)

return function(p1, p2)
	-- upvalues: ConstantsModule (copy), OpenPageModule (copy), Immutable (copy), ClosePageModule (copy)
	local p3 = p1 or { IsOpen = false, Route = ConstantsModule.PageRoute.NONE }
	
	if p2.type == OpenPageModule.name then
		p3 = Immutable.JoinDictionaries(p3, {
			IsOpen = true,
			Route = p2.route or ConstantsModule.PageRoute.NONE
		})
		
		return p3
	end
	if p2.type == ClosePageModule.name then
		p3 = Immutable.JoinDictionaries(p3, {
			IsOpen = false,
			Route = p2.route or ConstantsModule.PageRoute.NONE
		})
	end
	return p3
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ShareGame = game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame
local Immutable = require(game:GetService("CorePackages").Workspace.Packages.AppCommonLib).Immutable
local SetGameInfoCreatedModule = require(ShareGame.Actions.SetGameInfoCreated)

return function(p1, p2)
	-- upvalues: SetGameInfoCreatedModule (copy), Immutable (copy)
	local p3 = p1 or { Created = nil }
	
	if p2.type == SetGameInfoCreatedModule.name then
		p3 = Immutable.Set(p3, "Created", p2.Created)
	end
	return p3
end
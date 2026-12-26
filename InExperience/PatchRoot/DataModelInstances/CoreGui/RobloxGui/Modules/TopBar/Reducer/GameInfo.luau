-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CorePackages = game:GetService("CorePackages")
local RoduxModule = require(CorePackages.Packages.Rodux)
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local SetGameNameModule = require(script.Parent.Parent.Actions.SetGameName)

if require(script.Parent.Parent.Flags.FFlagTopBarDeprecateGameInfoRodux) then
	return nil
else
	return RoduxModule.createReducer({
		name = RobloxTranslatorModule:FormatByKey("CoreScripts.TopBar.GameNamePlaceHolder")
	}, {
		[SetGameNameModule.name] = function(_, p1)
			return { name = p1.gameName }
		end
	})
end
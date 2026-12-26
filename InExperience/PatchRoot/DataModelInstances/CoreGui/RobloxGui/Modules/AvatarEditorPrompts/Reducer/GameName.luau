-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CorePackages = game:GetService("CorePackages")
local RoduxModule = require(CorePackages.Packages.Rodux)
local _ = game:GetService("CoreGui"):WaitForChild("RobloxGui")

return RoduxModule.createReducer(require(CorePackages.Workspace.Packages.RobloxTranslator):FormatByKey("CoreScripts.AvatarEditorPrompts.GameNamePlaceHolder"), {
	[require(script.Parent.Parent.Actions.GameNameFetched).name] = function(_, p1)
		return p1.gameName
	end
})
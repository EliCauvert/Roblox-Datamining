-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Actions = script:FindFirstAncestor("ExpChat").Actions
local ClientSettingsLoadedModule = require(Actions.ClientSettingsLoaded)
local ClientSettingsChangedModule = require(Actions.ClientSettingsChanged)

return function(p1)
	-- upvalues: ClientSettingsLoadedModule (copy), UserGameSettings (copy), ClientSettingsChangedModule (copy)
	p1:dispatch(ClientSettingsLoadedModule({
		preferredTransparency = UserGameSettings.PreferredTransparency
	}))
	UserGameSettings:GetPropertyChangedSignal("PreferredTransparency"):Connect(function()
		-- upvalues: p1 (copy), ClientSettingsChangedModule (upval), UserGameSettings (upval)
		p1:dispatch(ClientSettingsChangedModule("preferredTransparency", UserGameSettings.PreferredTransparency))
	end)
end
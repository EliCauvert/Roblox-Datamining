-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local NetworkingUserSettings = require(script.Parent.Parent.dependencies).NetworkingUserSettings

return function()
	-- upvalues: NetworkingUserSettings (copy)
	return function(p1)
		-- upvalues: NetworkingUserSettings (upval)
		p1:dispatch(NetworkingUserSettings.GetUserSettingsMetadata.API())
	end
end
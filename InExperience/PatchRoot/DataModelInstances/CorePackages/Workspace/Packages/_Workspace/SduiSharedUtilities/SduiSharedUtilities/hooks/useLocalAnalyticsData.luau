-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("SduiSharedUtilities").Parent.React)

return function(ConfigKey, AppPage, p1)
	-- upvalues: ReactModule (copy)
	return ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ConfigKey (copy), AppPage (copy)
		local T = if p1 then p1 else {}
		T.configKey = ConfigKey
		T.appPage = AppPage
		
		return T
	end, { ConfigKey, AppPage, p1 })
end
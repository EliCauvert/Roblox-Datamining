-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.SduiCoreSystem)
local UseSduiSocialDataModule = require(ServerDrivenUi.DataStore.useSduiSocialData)

return function()
	-- upvalues: UseSduiSocialDataModule (copy), ReactModule (copy)
	local UseSduiSocialDataModuleResult = UseSduiSocialDataModule()
	
	return ReactModule.useMemo(function()
		-- upvalues: UseSduiSocialDataModuleResult (copy)
		return { social = UseSduiSocialDataModuleResult }
	end, { UseSduiSocialDataModuleResult })
end
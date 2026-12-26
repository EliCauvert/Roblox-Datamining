-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ReactModule = require(script:FindFirstAncestor("ProfileQRCode").Parent.React)
local ProfileQRCodeAnalyticsModule = require(script.Parent.ProfileQRCodeAnalytics)

return function()
	-- upvalues: ReactModule (copy), ProfileQRCodeAnalyticsModule (copy)
	return ReactModule.useContext(ProfileQRCodeAnalyticsModule)
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local VerifiedParentalConsentDialog = script:FindFirstAncestor("VerifiedParentalConsentDialog")
local ReactModule = require(VerifiedParentalConsentDialog.Parent.React)
local ScreenSizeContextModule = require(VerifiedParentalConsentDialog.Hooks.ScreenSizeContext)

return function()
	-- upvalues: ReactModule (copy), ScreenSizeContextModule (copy)
	return ReactModule.useContext(ScreenSizeContextModule)
end
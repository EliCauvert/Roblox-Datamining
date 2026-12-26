-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local EventNamesModule = require(ProfileQRCode.Analytics.EventNames)
local UseEffectOnceFunction = require(Parent.RoactUtils).Hooks.useEffectOnce
local UseShareLinkIdModule = require(ProfileQRCode.Rodux.useShareLinkId)
local _ = require(ProfileQRCode.Analytics.useAnalytics)

return function(p1, p2)
	-- upvalues: UseShareLinkIdModule (copy), EventNamesModule (copy), UseEffectOnceFunction (copy)
	local UseShareLinkIdModuleResult = UseShareLinkIdModule()
	UseEffectOnceFunction(function()
		-- upvalues: p1 (copy), EventNamesModule (upval), UseShareLinkIdModuleResult (copy)
		p1.fireEvent(EventNamesModule.QRPageLoad, { shareLinkId = UseShareLinkIdModuleResult })
	end, p2)
end
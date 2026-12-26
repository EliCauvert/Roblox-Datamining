-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local EventNamesModule = require(ProfileQRCode.Analytics.EventNames)
local UseEffectOnceFunction = require(Parent.RoactUtils).Hooks.useEffectOnce
local _ = require(ProfileQRCode.Analytics.useAnalytics)

return function(p1, p2)
	-- upvalues: UseEffectOnceFunction (copy), EventNamesModule (copy)
	UseEffectOnceFunction(function()
		-- upvalues: p1 (copy), EventNamesModule (upval)
		p1.fireEvent(EventNamesModule.QRPageLoadFailed)
	end, p2)
end
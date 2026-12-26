-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local UseSelectorFunction = require(ProfileQRCode.Parent.RoactUtils).Hooks.RoactRodux.useSelector
local CreateOrGetProfileShareUrlModule = require(ProfileQRCode.Networking.createOrGetProfileShareUrl)

return function()
	-- upvalues: UseSelectorFunction (copy), CreateOrGetProfileShareUrlModule (copy)
	return UseSelectorFunction(function(p1)
		-- upvalues: CreateOrGetProfileShareUrlModule (upval)
		return CreateOrGetProfileShareUrlModule.getStatus(p1)
	end)
end
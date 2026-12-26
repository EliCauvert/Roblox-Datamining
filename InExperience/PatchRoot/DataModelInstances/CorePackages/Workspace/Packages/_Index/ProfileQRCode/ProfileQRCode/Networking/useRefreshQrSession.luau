-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local UseDispatchFunction = require(ProfileQRCode.Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local RefreshQrSessionModule = require(ProfileQRCode.Networking.refreshQrSession)

return function()
	-- upvalues: UseDispatchFunction (copy), RefreshQrSessionModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	
	return function()
		-- upvalues: UseDispatchResult (copy), RefreshQrSessionModule (upval)
		return UseDispatchResult(RefreshQrSessionModule.API()):catch(function() end)
	end
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local CreateOrGetProfileShareUrlModule = require(ProfileQRCode.Networking.createOrGetProfileShareUrl)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch

return function()
	-- upvalues: UseDispatchFunction (copy), CreateOrGetProfileShareUrlModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	
	return function()
		-- upvalues: UseDispatchResult (copy), CreateOrGetProfileShareUrlModule (upval)
		return UseDispatchResult(CreateOrGetProfileShareUrlModule.API()):catch(function() end)
	end
end
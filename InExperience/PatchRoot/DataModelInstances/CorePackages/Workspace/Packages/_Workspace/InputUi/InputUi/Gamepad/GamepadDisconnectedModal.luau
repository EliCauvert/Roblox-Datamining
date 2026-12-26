-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ReactModule = require(script:FindFirstAncestor("InputUi").Parent.React)
local Players = game:GetService("Players")
local ThirdPartyUserService = nil
pcall(function()
	-- upvalues: ThirdPartyUserService (ref)
	ThirdPartyUserService = game:GetService("ThirdPartyUserService")
end)
local GamepadDisconnectedModalViewModule = require(script.Parent.GamepadDisconnectedModalView)

local function getPlatformOrRobloxUsername() --[[ Line: 11 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ThirdPartyUserService (ref), Players (copy)
	local UserPlatformName = if ThirdPartyUserService then ThirdPartyUserService:GetUserPlatformName() else ""
	
	if UserPlatformName == "" or UserPlatformName == nil then
		local LocalPlayer = Players.LocalPlayer
		
		if LocalPlayer then
			UserPlatformName = LocalPlayer.DisplayName or LocalPlayer.Name
		end
	end
	return UserPlatformName or ""
end

return function(_)
	-- upvalues: ThirdPartyUserService (ref), Players (copy), ReactModule (copy), GamepadDisconnectedModalViewModule (copy), getPlatformOrRobloxUsername (copy)
	return ReactModule.createElement(GamepadDisconnectedModalViewModule, { username = getPlatformOrRobloxUsername() })
end
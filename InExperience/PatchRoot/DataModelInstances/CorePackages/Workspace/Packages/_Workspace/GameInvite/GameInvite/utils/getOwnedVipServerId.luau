-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local PromiseModule = require(script:FindFirstAncestor("GameInvite").Parent.Promise)
local TryResult = nil

local function fetchOwnedVipServerId()
	local VipServerNumericId: number = game:GetVipServerNumericId()
	
	return if VipServerNumericId <= 0 then nil elseif game:GetService("RobloxReplicatedStorage"):WaitForChild("GetIsVipServerOwner", 2):InvokeServer() then VipServerNumericId else nil
end

return function()
	-- upvalues: TryResult (ref), PromiseModule (copy), fetchOwnedVipServerId (copy)
	if TryResult == nil then
		TryResult = PromiseModule.try(fetchOwnedVipServerId)
	end
	return TryResult
end
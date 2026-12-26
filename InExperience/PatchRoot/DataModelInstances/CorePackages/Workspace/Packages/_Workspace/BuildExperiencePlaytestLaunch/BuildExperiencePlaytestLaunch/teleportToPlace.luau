-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local PlaytestTeleportRemoteModule = require(script.Parent.playtestTeleportRemote)
local v1 = nil

local function getRemote() --[[ Line: 10 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: v1 (ref), RobloxReplicatedStorage (copy), PlaytestTeleportRemoteModule (copy)
	if v1 == nil then
		local RemoteName = RobloxReplicatedStorage:WaitForChild(PlaytestTeleportRemoteModule.REMOTE_NAME, math.huge)
		v1 = RemoteName
		
		return RemoteName
	else
		return v1
	end
end

return function(p1)
	-- upvalues: v1 (ref), RobloxReplicatedStorage (copy), PlaytestTeleportRemoteModule (copy), getRemote (copy)
	local Remote = getRemote()
	Remote:FireServer(p1)
end
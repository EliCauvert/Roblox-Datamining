-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local ClientReplicator = nil

return function()
	-- upvalues: ClientReplicator (ref)
	if ClientReplicator == nil then
		local NetworkClient = game:FindService("NetworkClient")
		
		if NetworkClient then
			ClientReplicator = NetworkClient:FindFirstChildOfClass("ClientReplicator")
		end
	end
	return if ClientReplicator and ClientReplicator:IsDescendantOf(game) then ClientReplicator else nil
end
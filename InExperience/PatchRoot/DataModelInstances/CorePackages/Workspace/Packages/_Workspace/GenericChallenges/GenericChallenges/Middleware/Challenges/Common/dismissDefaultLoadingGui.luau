-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local function defaultHasJoinConnected(): boolean
	return game:FindService("NetworkClient") ~= nil
end

return function(p1, p2)
	-- upvalues: defaultHasJoinConnected (copy)
	if (p2 or defaultHasJoinConnected)() then return end
	local ReplicatedFirst = game:GetService("ReplicatedFirst")
	local p3 = p1 or ReplicatedFirst
	
	if not p3:IsDefaultLoadingGuiRemoved() then
		p3:SetDefaultLoadingGuiRemoved()
	end
end
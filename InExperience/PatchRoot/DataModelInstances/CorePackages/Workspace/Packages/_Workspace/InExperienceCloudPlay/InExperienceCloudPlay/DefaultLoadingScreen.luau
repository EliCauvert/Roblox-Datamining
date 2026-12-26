-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReplicatedFirst = game:GetService("ReplicatedFirst")

return {
	isRemoved = function()
		-- upvalues: ReplicatedFirst (copy)
		return ReplicatedFirst:IsDefaultLoadingGuiRemoved()
	end,
	subscribeRemoved = function(Callback)
		-- upvalues: ReplicatedFirst (copy)
		local DefaultLoadingGuiRemovedConnection = ReplicatedFirst.DefaultLoadingGuiRemoved:Connect(Callback)
		
		return function()
			-- upvalues: DefaultLoadingGuiRemovedConnection (copy)
			DefaultLoadingGuiRemovedConnection:Disconnect()
		end
	end
}
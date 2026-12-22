local _ = script:FindFirstAncestor("RobloxAppHost").Parent

return {
	readUserId = function()
		local LocalPlayer = game:GetService("Players").LocalPlayer
		
		return if LocalPlayer == nil then nil else LocalPlayer.UserId
	end,
	readUser = function()
		local LocalPlayer = game:GetService("Players").LocalPlayer
		
		if LocalPlayer == nil then
			return nil
		else
			local Success, Result = pcall(function(): boolean
				-- upvalues: LocalPlayer (copy)
				return game:GetEngineFeature("ReadHasRobloxSubscriptionLua") and LocalPlayer.HasRobloxSubscription == true
			end)
			
			return {
				displayName = LocalPlayer.DisplayName,
				username = LocalPlayer.Name,
				isVerified = LocalPlayer.HasVerifiedBadge,
				hasRobloxSubscription = Success and Result
			}
		end
	end
}
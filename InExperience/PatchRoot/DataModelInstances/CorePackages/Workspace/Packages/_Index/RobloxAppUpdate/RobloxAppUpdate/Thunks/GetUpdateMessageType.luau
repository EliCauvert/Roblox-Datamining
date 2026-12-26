-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local RobloxAppUpdate = script:FindFirstAncestor("RobloxAppUpdate")
local Parent = RobloxAppUpdate.Parent
local _ = require(RobloxAppUpdate.Types)
local JoinGamePlayButtonFunction = require(Parent.DiscoveryAnalytics).Points.joinGamePlayButton
local UpdateMessageTypeModule = require(RobloxAppUpdate.UpdateMessageType)
local PromiseModule = require(Parent.Promise)
local Map = {
	[Enum.AppUpdateStatus.Available] = UpdateMessageTypeModule.Default,
	[Enum.AppUpdateStatus.AvailableBoundChannel] = UpdateMessageTypeModule.InternalChannel,
	[Enum.AppUpdateStatus.AvailableBetaProgram] = UpdateMessageTypeModule.BetaProgram
}

return function(p1, p2, p3, Ctx)
	-- upvalues: PromiseModule (copy), JoinGamePlayButtonFunction (copy), Map (copy)
	return function(_)
		-- upvalues: p2 (copy), p1 (copy), PromiseModule (upval), JoinGamePlayButtonFunction (upval), p3 (copy), Ctx (copy), Map (upval)
		if p2 and not p1:canPerformBinaryUpdate() then
			return PromiseModule.resolve(nil)
		else
			return p1:checkForUpdate():andThen(function(Result)
				-- upvalues: JoinGamePlayButtonFunction (upval), p3 (upval), Ctx (upval), PromiseModule (upval), Map (upval)
				local AppUpdateStatus = Result.appUpdateStatus
				JoinGamePlayButtonFunction(p3.InfluxDb, "checkForUpdate", { ctx = Ctx, appUpdateStatus = AppUpdateStatus })
				
				if Result.errorMessage then
					return PromiseModule.reject(Result.errorMessage)
				else
					return PromiseModule.resolve(Map[AppUpdateStatus])
				end
			end)
		end
	end
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceInspectAndBuy").Parent
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local TutilsModule = require(Parent.tutils)
local Players = game:GetService("Players")
local UserLibModule = require(Parent.UserLib)

local function selectPlayer(p1)
	return { playerName = p1.playerName, playerId = p1.playerId }
end

return function()
	-- upvalues: UseSelectorFunction (copy), selectPlayer (copy), TutilsModule (copy), Players (copy), UserLibModule (copy)
	local UseSelectorResult = UseSelectorFunction(selectPlayer, TutilsModule.deepEqual)
	local PlayerName = if UseSelectorResult then UseSelectorResult.playerName else nil
	local Number = if UseSelectorResult then tonumber(UseSelectorResult.playerId) else nil
	local Player = Number and Players:GetPlayerByUserId(Number)
	
	return {
		playerName = PlayerName,
		playerId = Number,
		hasVerifiedBadge = if Player then UserLibModule.Utils.isPlayerVerified(Player) else false
	}
end
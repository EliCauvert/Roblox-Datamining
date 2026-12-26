-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local _ = require(Parent1.Signals)
local CreateSignalMapFunction = require(Parent1.CoreScriptsRoactCommon).Utilities.createSignalMap
local _ = require(Parent.LeaderboardStoreTypes)
local LeaderboardStoreModule = require(Parent.LeaderboardStore)

return function(p1, p2)
	-- upvalues: LeaderboardStoreModule (copy), CreateSignalMapFunction (copy)
	return function()
		-- upvalues: p1 (copy), p2 (copy), LeaderboardStoreModule (upval), CreateSignalMapFunction (upval)
		local NewLeaderboardStore = LeaderboardStoreModule.new(if p1 then p1 else game:GetService("Teams"), if p2 then p2 else game:GetService("Players"))
		
		return {
			getGameStatsList = function()
				-- upvalues: NewLeaderboardStore (ref), CreateSignalMapFunction (upval)
				if NewLeaderboardStore then
					return NewLeaderboardStore:getGameStatsList()
				else
					return CreateSignalMapFunction()
				end
			end,
			getTeamList = function()
				-- upvalues: NewLeaderboardStore (ref), CreateSignalMapFunction (upval)
				if NewLeaderboardStore then
					return NewLeaderboardStore:getTeamList()
				else
					return CreateSignalMapFunction()
				end
			end,
			getTeamPlayerList = function(p3, p4)
				-- upvalues: NewLeaderboardStore (ref), CreateSignalMapFunction (upval)
				if NewLeaderboardStore then
					return NewLeaderboardStore:getTeamPlayerList(p3, p4)
				else
					return CreateSignalMapFunction()
				end
			end,
			getPlayerEntry = function(p3, p4)
				-- upvalues: NewLeaderboardStore (ref)
				return if NewLeaderboardStore then NewLeaderboardStore:getPlayerEntry(p3, p4) else nil
			end,
			cleanUp = function()
				-- upvalues: NewLeaderboardStore (ref)
				NewLeaderboardStore:destroy()
				NewLeaderboardStore = nil
			end
		}
	end
end
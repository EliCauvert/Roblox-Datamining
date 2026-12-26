-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.Signals)
local _ = require(Parent.LeaderboardStore)

local function getSortedPlayerInstances(List)
	local List1 = {}
	
	for _, Value in List do
		for _, Player in Value.players do
			table.insert(List1, {
				teamId = Value.teamId,
				teamOrder = Value.order(false),
				playerOrder = Player.order(false),
				playerInstance = Player
			})
		end
	end
	table.sort(List1, function(A, B): boolean
		return if A.teamOrder == B.teamOrder then A.playerOrder < B.playerOrder else A.teamOrder < B.teamOrder
	end)
	
	return List1
end

return {
	getNextPlayerInstance = function(p1, p2, TeamId)
		-- upvalues: getSortedPlayerInstances (copy)
		local SortedPlayerInstances = getSortedPlayerInstances(p1)
		local PlayerInstance = nil
		
		for i, SortedPlayerInstance in SortedPlayerInstances do
			if SortedPlayerInstance.playerInstance.userId == p2.userId then
				if SortedPlayerInstance.playerInstance.object ~= p2.object then
					return SortedPlayerInstance.playerInstance
				end
				local SortedPlayerInstance1 = if i - 1 > 0 then SortedPlayerInstances[i - 1] else nil
				local SortedPlayerInstance2 = if i + 1 <= #SortedPlayerInstances then SortedPlayerInstances[i + 1] else nil
				
				if SortedPlayerInstance2 then
					PlayerInstance = if SortedPlayerInstance2.teamId == TeamId or not SortedPlayerInstance1 or SortedPlayerInstance1.teamId ~= TeamId then SortedPlayerInstance2.playerInstance else SortedPlayerInstance1.playerInstance
				elseif SortedPlayerInstance1 then
					PlayerInstance = SortedPlayerInstance1.playerInstance
				end
			end
		end
		return PlayerInstance
	end,
	getFirstPlayerInstance = function(List)
		local v1 = nil
		local A = math.huge
		
		for _, Value in List do
			if next(Value.players) then
				local OrderResult = Value.order(false)
				
				if not (v1 and A < OrderResult) then
					for _, Player in Value.players do
						if not v1 or Player.order(false) < v1.order(false) then
							v1 = Player
							A = OrderResult
						end
					end
				end
			end
		end
		return v1
	end
}
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local _ = require(script.Parent.VoiceChatServiceManager)

local function getPlayerPrimaryPart(Player: Player) --[[ Line: 4 | Recovered 7 calls inlined by the compiler ]]
	return Player and (Player.Character and Player.Character.PrimaryPart)
end

local function getPlayerDistanceFrom(Player, p1) --[[ Line: 8 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: getPlayerPrimaryPart (copy)
	local PlayerPrimaryPart = getPlayerPrimaryPart(Player)
	
	return if PlayerPrimaryPart then (PlayerPrimaryPart.Position - p1).Magnitude else nil
end

return {
	getComparator = function(p1)
		-- upvalues: getPlayerPrimaryPart (copy), getPlayerDistanceFrom (copy)
		return function(A, B): boolean
			-- upvalues: p1 (copy), getPlayerPrimaryPart (upval), getPlayerDistanceFrom (upval)
			local v1 = getPlayerPrimaryPart(A)
			local v2 = getPlayerPrimaryPart(B)
			
			if not v1 and not v2 then
				return A.Name:lower() < B.Name:lower()
			elseif v1 and not v2 then
				return true
			elseif v1 or not v2 then
				return getPlayerDistanceFrom(A, p1) < getPlayerDistanceFrom(B, p1)
			else
				return false
			end
		end
	end,
	getSortedPlayers = function(Players, p1, p2, p3, p4, Player, p5)
		-- upvalues: getPlayerPrimaryPart (copy), getPlayerDistanceFrom (copy)
		local List = {}
		
		local function v7(A, B): boolean
			-- upvalues: p2 (copy)
			local v1 = getPlayerPrimaryPart(A)
			local v2 = getPlayerPrimaryPart(B)
			
			if not v1 and not v2 then
				return A.Name:lower() < B.Name:lower()
			elseif v1 and not v2 then
				return true
			elseif v1 or not v2 then
				return getPlayerDistanceFrom(A, p2) < getPlayerDistanceFrom(B, p2)
			else
				return false
			end
		end
		
		for UserId, _ in pairs(p1.participants) do
			local Player1 = Players:GetPlayerByUserId(UserId)
			
			if Player1 and Player ~= Player1 and (p5 or getPlayerPrimaryPart(Player1)) then
				if p3 and Player1 then
					if p3 < getPlayerDistanceFrom(Player1, p2) then
						continue
					end
				end
				if not p4 or p1:getRecentUsersInteractionData()[tostring(Player1.UserId)] then
					table.insert(List, Player1)
				end
			end
		end
		table.sort(List, v7)
		
		return List
	end
}
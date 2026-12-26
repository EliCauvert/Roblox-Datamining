-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local function isTime(A: number): boolean
	return type(A) == "number" and A >= 0 and A < math.huge
end

local function isUnset(MusicAssetId): boolean --[[ Line: 16 | Recovered 2 calls inlined by the compiler ]]
	return MusicAssetId == nil or (MusicAssetId == "" or MusicAssetId == 0)
end

return {
	getVideoEdits = function(p1)
		-- upvalues: isUnset (copy)
		local Trim = nil
		local TrimStartTime = p1.trimStartTime
		local Flag = false
		
		if isUnset(TrimStartTime) then
			local TrimEndTime = p1.trimEndTime
			
			if TrimEndTime ~= nil and (TrimEndTime ~= "" and TrimEndTime ~= 0) then
				Flag = true
			end
		else
			Flag = true
		end
		if Flag then
			local TrimStartTime1: number = p1.trimStartTime
			local Flag1 = false
			
			if type(TrimStartTime1) == "number" and (TrimStartTime1 >= 0 and TrimStartTime1 < math.huge) then
				local TrimEndTime: number = p1.trimEndTime
				
				if type(TrimEndTime) == "number" and (TrimEndTime >= 0 and TrimEndTime < math.huge) then
					local TrimStartTime2 = p1.trimStartTime
					local TrimEndTime1 = p1.trimEndTime
					
					if TrimEndTime1 <= TrimStartTime2 then
						return nil, false
					end
					Trim = { startTime = TrimStartTime2, endTime = TrimEndTime1 }
				else
					Flag1 = true
				end
			else
				Flag1 = true
			end
			if Flag1 then
				return nil, false
			end
		end
		local Music = nil
		local MusicAssetId = p1.musicAssetId
		local Flag2 = false
		
		if isUnset(MusicAssetId) then
			local MusicStartTime = p1.musicStartTime
			
			if MusicStartTime ~= nil and (MusicStartTime ~= "" and MusicStartTime ~= 0) then
				Flag2 = true
			end
		else
			Flag2 = true
		end
		if Flag2 then
			local MusicAssetId1: string = p1.musicAssetId
			local MusicStartTime = if p1.musicStartTime == nil then 0 else p1.musicStartTime
			
			if type(MusicAssetId1) == "string" and string.match(MusicAssetId1, "^%d+$") ~= nil and not ((tonumber(MusicAssetId1) or 0) <= 0) and (tonumber(MusicAssetId1) or 0) ~= math.huge and (type(MusicStartTime) == "number" and (MusicStartTime >= 0 and MusicStartTime < math.huge)) then
				Music = { assetId = MusicAssetId1, startTime = MusicStartTime }
			else
				return nil, false
			end
		end
		return if Trim == nil and Music == nil then nil else { trim = Trim, music = Music }, true
	end,
	getPlaybackRange = function(p1: number, p2)
		local Smallest: number = if p2 then math.min(p2.startTime, p1) else 0
		
		if p2 then
			return Smallest, (math.min(p2.endTime, p1))
		else
			return Smallest, p1
		end
	end
}
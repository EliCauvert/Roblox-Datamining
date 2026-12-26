-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

return {
	MS_PER_DAY = 86400000,
	toStartMs = function(p1)
		if type(p1) == "string" then
			local Success, Result = pcall(DateTime.fromIsoDate, p1)
			
			return if Success and Result ~= nil then Result.UnixTimestampMillis else 0
		else
			return 0
		end
	end,
	campaignEndMs = function(p1, p2: number): number
		return p1 + math.max(0, p2 - 1) * 86400000
	end,
	campaignEndExclusiveMs = function(p1, p2: number): number
		return p1 + math.max(0, p2) * 86400000
	end,
	hasActiveCampaign = function(List, p1, p2): boolean
		if List == nil or p1 == nil or p1 == 0 then
			return false
		end
		local Text = tostring(p1)
		
		for _, Value in List do
			if Value.targetUniverseId == Text and (Value.status ~= "CANCELLED" and Value.deliveryStatus ~= "REJECTED") then
				if Value.deliveryStatus == "IN_REVIEW" then
					return true
				end
				if Value.status ~= "PAUSED" then
					local StartTime = Value.schedule.startTime
					local UnixTimestampMillis = nil
					
					if type(StartTime) == "string" then
						local Success, Result = pcall(DateTime.fromIsoDate, StartTime)
						UnixTimestampMillis = if Success and Result ~= nil then Result.UnixTimestampMillis else 0
					else
						UnixTimestampMillis = 0
					end
					local IsDurationInDaysAbove: boolean = UnixTimestampMillis > 0 and Value.schedule.durationInDays > 0
					
					if Value.deliveryStatus == "SERVING" and not IsDurationInDaysAbove then
						return true
					elseif p2 < UnixTimestampMillis + math.max(0, Value.schedule.durationInDays) * 86400000 then
						return true
					end
					continue
				end
			end
		end
		return false
	end
}
return {
	evaluate = function(p1, p2)
		return if p1 == nil then 1 elseif p1.seconds <= 0 then p1.to else p1.from + (p1.to - p1.from) * math.clamp((p2 - p1.startedAt) / p1.seconds, 0, 1)
	end,
	transition = function(p1, p2, p3, StartedAt, Seconds, Seconds1)
		if p2 == p3 then
			return p1
		elseif p3 == "hidden" then
			return nil
		else
			local To = if p2 == "hidden" then nil elseif p1 == nil then 1 elseif p1.seconds <= 0 then p1.to else p1.from + (p1.to - p1.from) * math.clamp((StartedAt - p1.startedAt) / p1.seconds, 0, 1)
			
			return if p3 == "shown" then {
				to = 1,
				startedAt = StartedAt,
				from = To or 0,
				seconds = Seconds
			} else {
				to = 0,
				startedAt = StartedAt,
				from = To or 1,
				seconds = Seconds1
			}
		end
	end
}
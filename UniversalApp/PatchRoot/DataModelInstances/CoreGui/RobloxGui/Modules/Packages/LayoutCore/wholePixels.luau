return function(Value: number): number
	local Floored: number = if Value >= 0 then math.floor(Value) else math.ceil(Value)
	
	return if Floored == 0 then 0 else Floored
end
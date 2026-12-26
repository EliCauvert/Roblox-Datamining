-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local DevConsoleFixTimestampDST = game:DefineFastFlag("DevConsoleFixTimestampDST", false)

local function numberWithZero(Hour: number): string --[[ Line: 4 | Recovered 3 calls inlined by the compiler ]]
	return (if Hour < 10 then "0" else "") .. Hour
end

return function(p1): string
	-- upvalues: DevConsoleFixTimestampDST (copy), numberWithZero (copy)
	local Hour = nil
	local Min = nil
	local Sec = nil
	if DevConsoleFixTimestampDST then
		local DateInfo = os.date("*t", p1)
		Hour = DateInfo.hour
		Min = DateInfo.min
		Sec = DateInfo.sec
	else
		local FlooredRemainder = math.floor(p1 - os.time() + tick()) % 86400
		Hour = math.floor(FlooredRemainder / 3600)
		local FlooredRemainderDelta = FlooredRemainder - Hour * 3600
		Min = math.floor(FlooredRemainderDelta / 60)
		Sec = FlooredRemainderDelta - Min * 60
	end
	return string.format("%s:%s:%s", numberWithZero(Hour), numberWithZero(Min), numberWithZero(Sec))
end
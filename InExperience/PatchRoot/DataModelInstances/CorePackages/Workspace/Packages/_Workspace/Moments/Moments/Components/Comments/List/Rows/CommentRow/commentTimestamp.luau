-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local function getAgeMilliseconds(p1, p2): number --[[ Line: 22 | Recovered 2 calls inlined by the compiler ]]
	return (math.max(p2 - p1, 0))
end

local function getNextBucketBoundary(A, B, C, D: number): number --[[ Line: 55 | Recovered 6 calls inlined by the compiler ]]
	return A + math.min((math.floor(B / C) + 1) * C, D)
end

return {
	parseTimestamp = function(p1)
		if p1 == "" then
			return nil
		else
			local Success, Result = pcall(DateTime.fromIsoDate, p1)
			
			return if Success and Result ~= nil then Result.UnixTimestampMillis else nil
		end
	end,
	getRelativeAge = function(p1, p2)
		-- upvalues: getAgeMilliseconds (copy)
		if p1 == nil then
			return nil
		else
			local AgeMilliseconds: number = getAgeMilliseconds(p1, p2)
			
			return if AgeMilliseconds < 60000 then { unit = "now", count = 0 } elseif AgeMilliseconds < 3600000 then {
				unit = "minutes",
				count = math.floor(AgeMilliseconds / 60000)
			} elseif AgeMilliseconds < 86400000 then {
				unit = "hours",
				count = math.floor(AgeMilliseconds / 3600000)
			} elseif AgeMilliseconds < 604800000 then {
				unit = "days",
				count = math.floor(AgeMilliseconds / 86400000)
			} elseif AgeMilliseconds < 2592000000 then {
				unit = "weeks",
				count = math.floor(AgeMilliseconds / 604800000)
			} elseif AgeMilliseconds < 31536000000 then {
				unit = "months",
				count = math.floor(AgeMilliseconds / 2592000000)
			} else {
				unit = "years",
				count = math.floor(AgeMilliseconds / 31536000000)
			}
		end
	end,
	getNextChangeTimestamp = function(A: number, B: number): number?
		-- upvalues: getAgeMilliseconds (copy), getNextBucketBoundary (copy)
		if A == nil then
			return nil
		else
			local AgeMilliseconds: number = getAgeMilliseconds(A, B)
			
			return if AgeMilliseconds < 60000 then A + 60000 elseif AgeMilliseconds < 3600000 then getNextBucketBoundary(A, AgeMilliseconds, 60000, 3600000) elseif AgeMilliseconds < 86400000 then getNextBucketBoundary(A, AgeMilliseconds, 3600000, 86400000) elseif AgeMilliseconds < 604800000 then getNextBucketBoundary(A, AgeMilliseconds, 86400000, 604800000) elseif AgeMilliseconds < 2592000000 then getNextBucketBoundary(A, AgeMilliseconds, 604800000, 2592000000) elseif AgeMilliseconds < 31536000000 then getNextBucketBoundary(A, AgeMilliseconds, 2592000000, 31536000000) else getNextBucketBoundary(A, AgeMilliseconds, 31536000000, math.huge)
		end
	end
}
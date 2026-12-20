local RshiftFunction = bit32.rshift
local LogFunction = math.log
local FloorFunction = math.floor

return function(p1): number
	-- upvalues: RshiftFunction (copy), LogFunction (copy), FloorFunction (copy)
	local RshiftResult = RshiftFunction(p1, 0)
	
	return if RshiftResult == 0 then 32 else 31 - FloorFunction(LogFunction(RshiftResult) / 0.6931471805599453)
end
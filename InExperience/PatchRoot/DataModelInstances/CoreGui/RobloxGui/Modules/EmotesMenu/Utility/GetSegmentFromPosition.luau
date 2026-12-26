-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ConstantsModule = require(script.Parent.Parent.Constants)

return function(Vector): number
	-- upvalues: ConstantsModule (copy)
	local Degrees = math.deg((math.atan2(Vector.X, Vector.Y)))
	
	if Degrees < 0 then
		Degrees += 360
	end
	local A = 360 / ConstantsModule.EmotesPerPage
	local CeiledSegmentsStartRotation = math.ceil(math.ceil(math.fmod(Degrees + math.ceil(A / 2), 360) / A) + (ConstantsModule.SegmentsStartRotation + 90) / A)
	
	if ConstantsModule.EmotesPerPage < CeiledSegmentsStartRotation then
		CeiledSegmentsStartRotation -= ConstantsModule.EmotesPerPage
		
		return CeiledSegmentsStartRotation
	end
	if CeiledSegmentsStartRotation < 1 then
		CeiledSegmentsStartRotation += ConstantsModule.EmotesPerPage
	end
	return CeiledSegmentsStartRotation
end
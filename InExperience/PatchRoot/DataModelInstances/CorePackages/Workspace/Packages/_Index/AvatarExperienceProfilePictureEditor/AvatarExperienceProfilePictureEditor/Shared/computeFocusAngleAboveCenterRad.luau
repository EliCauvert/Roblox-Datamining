-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ConstantsModule = require(script.Parent.Parent.Constants)

return function(p1): number
	-- upvalues: ConstantsModule (copy)
	return (math.atan2(p1.viewportHeightPix / 2 - (p1.cutoutTopOffsetPix + p1.cutoutDiameterPix / 2), p1.viewportHeightPix / 2 / math.tan(math.rad(p1.cameraFieldOfViewDeg or ConstantsModule.CameraFieldOfViewDeg) / 2)))
end
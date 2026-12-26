-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ConstantsModule = require(script.Parent.Parent.Constants)

return function(p1): number
	-- upvalues: ConstantsModule (copy)
	local ViewportHeightPix: number = p1.viewportHeightPix
	local CutoutTopOffsetPix = p1.cutoutTopOffsetPix
	local CutoutDiameterPix: number = p1.cutoutDiameterPix
	local X = ViewportHeightPix / 2 / math.tan(math.rad(p1.cameraFieldOfViewDeg or ConstantsModule.CameraFieldOfViewDeg) / 2)
	local Y = ViewportHeightPix / 2 - CutoutTopOffsetPix
	
	return (math.deg(math.atan2(Y, X) - math.atan2(Y - CutoutDiameterPix, X)))
end
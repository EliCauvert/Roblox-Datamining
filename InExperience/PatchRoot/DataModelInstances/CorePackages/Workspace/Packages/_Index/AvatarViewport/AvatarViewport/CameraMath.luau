-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ConstantsModule = require(script.Parent.Constants)
local Module = {
	clampYRotDeg = function(Value: number): number
		-- upvalues: ConstantsModule (copy)
		return (math.clamp(Value, -ConstantsModule.YRotMaxDeg, ConstantsModule.YRotMaxDeg))
	end,
	clampDistanceScale = function(Value: number): number
		-- upvalues: ConstantsModule (copy)
		return (math.clamp(Value, ConstantsModule.ZoomMinScale, ConstantsModule.ZoomMaxScale))
	end,
	getSliderValueFromYRotDeg = function(Scale): number
		-- upvalues: ConstantsModule (copy)
		return (math.clamp(Scale * ConstantsModule.SliderMax / ConstantsModule.YRotMaxDeg, -ConstantsModule.SliderMax, ConstantsModule.SliderMax))
	end,
	getYRotDegFromSliderValue = function(Scale): number
		-- upvalues: ConstantsModule (copy)
		return (math.clamp(Scale * ConstantsModule.YRotMaxDeg / ConstantsModule.SliderMax, -ConstantsModule.YRotMaxDeg, ConstantsModule.YRotMaxDeg))
	end,
	getCameraDistanceScaleFromSliderValue = function(ClampedValue): number
		-- upvalues: ConstantsModule (copy)
		local NewSliderMax = -ClampedValue / ConstantsModule.SliderMax + 1
		
		return (1 - ConstantsModule.ZoomMinScale) * NewSliderMax * NewSliderMax + ConstantsModule.ZoomMinScale
	end,
	getSliderValueFromCameraDistanceScale = function(p1): number
		-- upvalues: ConstantsModule (copy)
		return (math.clamp((math.sqrt((math.max(0, (p1 - ConstantsModule.ZoomMinScale) / (1 - ConstantsModule.ZoomMinScale)))) - 1) * -ConstantsModule.SliderMax, -ConstantsModule.SliderMax, ConstantsModule.SliderMax))
	end
}

function Module.adjustDistanceScaleByZoomGesture(p1, Scale: number)
	-- upvalues: Module (copy), ConstantsModule (copy)
	return Module.clampDistanceScale(Module.getCameraDistanceScaleFromSliderValue((math.clamp(Module.getSliderValueFromCameraDistanceScale(p1) + Scale * 2, -ConstantsModule.SliderMax, ConstantsModule.SliderMax))))
end

function Module.adjustDistanceScaleBySliderStep(p1, p2)
	-- upvalues: Module (copy), ConstantsModule (copy)
	return Module.clampDistanceScale(Module.getCameraDistanceScaleFromSliderValue((math.clamp(Module.getSliderValueFromCameraDistanceScale(p1) + p2, -ConstantsModule.SliderMax, ConstantsModule.SliderMax))))
end

Module.PINCH_DELTA_TO_ZOOM_DELTA = 0.05

return Module
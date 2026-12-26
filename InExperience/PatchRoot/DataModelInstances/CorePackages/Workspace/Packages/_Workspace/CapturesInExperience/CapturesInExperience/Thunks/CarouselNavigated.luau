-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local CarouselIndexSelectedModule = require(Parent.Actions.CarouselIndexSelected)
local ConstantsModule = require(Parent.Constants)

return function(Left)
	-- upvalues: ConstantsModule (copy), CarouselIndexSelectedModule (copy)
	return function(p1)
		-- upvalues: ConstantsModule (upval), Left (copy), CarouselIndexSelectedModule (upval)
		local Captures = p1:getState()[ConstantsModule.RoduxKey].Captures
		p1:dispatch(CarouselIndexSelectedModule((math.clamp(p1:getState()[ConstantsModule.RoduxKey].Carousel.SelectedCaptureIndex + (if Left == ConstantsModule.CarouselDirection.Left then -1 else 1), 1, #Captures))))
	end
end
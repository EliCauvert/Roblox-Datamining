-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local RoactModule = require(Parent.Roact)
local UIBloxModule = require(Parent.UIBlox)
local SharedFlagsModule = require(Parent.SharedFlags)
local Panel3D = UIBloxModule.Core.VR.Panel3D
local UseIsFPSAtTargetFunction = require(Parent.SplashScreenManager).useIsFPSAtTarget
local RoundedCornersFrameModule = require(script.Parent.RoundedCornersFrame)
local Object = require(Parent.LuauPolyfill).Object
local UseIsSpatialFunction = require(Parent.Responsive).useIsSpatial
local GetFFlagEnableVRWrapperTransparencyFunction = SharedFlagsModule.GetFFlagEnableVRWrapperTransparency
local RoundedCornerRadius = require(script.Parent.Constants).ROUNDED_CORNER_RADIUS

return function(p1)
	-- upvalues: UseIsFPSAtTargetFunction (copy), Object (copy), UseIsSpatialFunction (copy), RoactModule (copy), RoundedCornersFrameModule (copy), RoundedCornerRadius (copy), GetFFlagEnableVRWrapperTransparencyFunction (copy), ReactModule (copy), Panel3D (copy)
	local UseIsFPSAtTargetResult = UseIsFPSAtTargetFunction()
	local AssignResult = Object.assign({}, p1.vrProps, { hidden = p1.vrProps.hidden or not UseIsFPSAtTargetResult })
	
	if UseIsSpatialFunction() then
		return ReactModule.createElement(Panel3D, AssignResult, if AssignResult.roundedCornersFrameColor then {
			RoundedFrame = RoactModule.createElement(RoundedCornersFrameModule, {
				cornerRadius = RoundedCornerRadius / (384 / (AssignResult.virtualScreenSize.X / AssignResult.partSize.X)),
				backgroundColor = AssignResult.roundedCornersFrameColor,
				backgroundTransparency = GetFFlagEnableVRWrapperTransparencyFunction() and AssignResult.backgroundTransparency or 0
			}, p1[RoactModule.Children])
		} else p1[RoactModule.Children])
	else
		return ReactModule.createElement(p1.component, p1.props, p1[RoactModule.Children])
	end
end
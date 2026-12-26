-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local VRUtil = require(script:FindFirstAncestor("VrSpatialUi").Parent.VrCommon).VRUtil
local SpatialUIHeadLookDotNoMovementThresholdRatio = game:DefineFastInt("SpatialUIHeadLookDotNoMovementThreshold", 990) / 1000
local Module = {}
Module.__index = Module

function Module:getCurrentStableCameraCFrame()
	return self.lastCameraCFrame
end

function Module:updateAndCheckCameraMoved(): boolean
	-- upvalues: VRUtil (copy), SpatialUIHeadLookDotNoMovementThresholdRatio (copy)
	local UserCFrameWorldSpace = VRUtil.GetUserCFrameWorldSpace(Enum.UserCFrame.Head)
	
	if not self.lastUserHeadCFrame then
		self.lastUserHeadCFrame = UserCFrameWorldSpace
		self.lastCameraCFrame = workspace.CurrentCamera.CFrame
		
		return true
	end
	local IsDotProductBelow = self.lastUserHeadCFrame.LookVector:Dot(UserCFrameWorldSpace.LookVector) < SpatialUIHeadLookDotNoMovementThresholdRatio
	
	if workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable and not IsDotProductBelow then
		return false
	else
		self.lastUserHeadCFrame = UserCFrameWorldSpace
		self.lastCameraCFrame = workspace.CurrentCamera.CFrame
		
		return true
	end
end

function Module.new()
	-- upvalues: Module (copy)
	local Config = { lastUserHeadCFrame = nil, lastCameraCFrame = nil }
	setmetatable(Config, Module)
	
	return Config
end

return Module
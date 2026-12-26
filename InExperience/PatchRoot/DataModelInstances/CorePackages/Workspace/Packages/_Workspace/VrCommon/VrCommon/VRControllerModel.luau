-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local VRService = game:GetService("VRService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VrCommon = script:FindFirstAncestor("VrCommon")
local ViveControllerModule = require(VrCommon.Controllers.ViveController)
local TouchControllerModule = require(VrCommon.Controllers.TouchController)
local RiftControllerModule = require(VrCommon.Controllers.RiftController)
local IndexControllerModule = require(VrCommon.Controllers.IndexController)
local VRUtilModule = require(VrCommon.VRUtil)
local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
	Players.Changed:wait()
	LocalPlayer = Players.LocalPlayer
end
local Module = {}
Module.__index = Module

function Module.new(UserCFrame)
	-- upvalues: Module (copy), VRService (copy)
	local Meta = setmetatable({}, Module)
	Meta.userCFrame = UserCFrame
	Meta.enabled = false
	Meta.currentModel = nil
	Meta.currentVRDeviceName = VRService.VRDeviceName
	Meta.modelIsInWorkspace = false
	Meta.onVRDeviceChangedConn = nil
	Meta.onCurrentCameraChangedConn = nil
	Meta.onUserCFrameEnabledChangedConn = nil
	Meta.onInputBeganConn = nil
	Meta.onInputChangedConn = nil
	Meta.onInputEndedConn = nil
	Meta.controllerModel = nil
	
	return Meta
end

function Module:createControllerModel()
	-- upvalues: VRUtilModule (copy), ViveControllerModule (copy), RiftControllerModule (copy), IndexControllerModule (copy), TouchControllerModule (copy)
	local CurrentControllerType = VRUtilModule.getCurrentControllerType()
	
	if CurrentControllerType == "Vive" then
		self.controllerModel = ViveControllerModule.new(self.userCFrame)
		
		return
	end
	if CurrentControllerType == "Rift" then
		self.controllerModel = RiftControllerModule.new(self.userCFrame)
		
		return
	end
	if CurrentControllerType == "Index" then
		self.controllerModel = IndexControllerModule.new(self.userCFrame)
		
		return
	end
	if CurrentControllerType == "Touch" then
		self.controllerModel = TouchControllerModule.new(self.userCFrame)
	else
		self.controllerModel = RiftControllerModule.new(self.userCFrame)
	end
end

function Module:setCurrentModel()
	-- upvalues: VRService (copy)
	if self.currentModel then
		self:setModelInWorkspace(false)
	end
	if not self.controllerModel then
		self:createControllerModel()
	end
	self.currentModel = self.controllerModel
	
	if self.enabled then
		self:setModelInWorkspace(VRService:GetUserCFrameEnabled(self.userCFrame))
	end
end

function Module:setModelInWorkspace(ModelIsInWorkspace)
	if not self.currentModel then return end
	if ModelIsInWorkspace ~= self.modelIsInWorkspace then
		self.modelIsInWorkspace = ModelIsInWorkspace
		
		if not self.currentModel.model then
			self.currentModel:setInWorkspace(ModelIsInWorkspace)
		elseif self.modelIsInWorkspace then
			self.currentModel.model.Parent = workspace
		else
			self.currentModel.model.Parent = nil
		end
	end
end

function Module:setEnabled(Enabled)
	-- upvalues: VRService (copy), UserInputService (copy)
	if Enabled ~= self.enabled then
		self.enabled = Enabled
		
		if self.enabled then
			self:setCurrentModel()
			self.onCurrentCameraChangedConn = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
				-- upvalues: self (copy), VRService (upval)
				self:setModelInWorkspace(VRService:GetUserCFrameEnabled(self.userCFrame))
			end)
			self.onUserCFrameEnabledChangedConn = VRService.UserCFrameEnabled:connect(function(UserCFrame, ModelIsInWorkspace)
				-- upvalues: self (copy)
				if UserCFrame == self.userCFrame then
					self:setModelInWorkspace(ModelIsInWorkspace)
				end
			end)
			self.onInputBeganConn = UserInputService.InputBegan:connect(function(...)
				-- upvalues: self (copy)
				self:onInputBegan(...)
			end)
			self.onInputChangedConn = UserInputService.InputChanged:connect(function(...)
				-- upvalues: self (copy)
				self:onInputChanged(...)
			end)
			self.onInputEndedConn = UserInputService.InputEnded:connect(function(...)
				-- upvalues: self (copy)
				self:onInputEnded(...)
			end)
			self:setModelInWorkspace(VRService:GetUserCFrameEnabled(self.userCFrame))
			
			return
		end
		if self.onVRDeviceChangedConn then
			self.onVRDeviceChangedConn:disconnect()
			self.onVRDeviceChangedConn = nil
		end
		if self.onCurrentCameraChangedConn then
			self.onCurrentCameraChangedConn:disconnect()
			self.onCurrentCameraChangedConn = nil
		end
		if self.onUserCFrameEnabledChangedConn then
			self.onUserCFrameEnabledChangedConn:disconnect()
			self.onUserCFrameEnabledChangedConn = nil
		end
		if self.onInputBeganConn then
			self.onInputBeganConn:disconnect()
			self.onInputBeganConn = nil
		end
		if self.onInputChangedConn then
			self.onInputChangedConn:disconnect()
			self.onInputChangedConn = nil
		end
		if self.onInputEndedConn then
			self.onInputEndedConn:disconnect()
			self.onInputEndedConn = nil
		end
		if self.currentModel then
			self:setModelInWorkspace(false)
		end
	end
end

function Module:update(_)
	-- upvalues: VRUtilModule (copy)
	if not self.enabled then return end
	if self.currentModel then
		self.currentModel:setCFrameAndScale(VRUtilModule.GetUserCFrameWorldSpace(self.userCFrame), workspace.CurrentCamera.HeadScale)
	end
end

function Module:onInputBegan(p1, _)
	if not self.enabled or not self.modelIsInWorkspace then return end
	if self.currentModel then
		self.currentModel:onInputBegan(p1)
	end
end

function Module:onInputChanged(p1, _)
	if not self.enabled or not self.modelIsInWorkspace then return end
	if self.currentModel then
		self.currentModel:onInputChanged(p1)
	end
end

function Module:onInputEnded(p1, _)
	if self.currentModel then
		self.currentModel:onInputEnded(p1)
	end
end

function Module:getButtonPosition(p1)
	if self.currentModel and self.currentModel.getButtonPart then
		local ButtonPart = self.currentModel:getButtonPart(p1)
		
		if ButtonPart then
			return ButtonPart.Position
		end
	end
end

return Module
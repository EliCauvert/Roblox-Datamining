-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.6ms ]]

local Parent = script:FindFirstAncestor("VrCommon").Parent
local StarterGui = game:GetService("StarterGui")
local VRService = game:GetService("VRService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local CreateFunction = require(Parent.AppCommonLib).Create
local LaserPointerModule = require(script.Parent.LaserPointer)
local VRControllerModelModule = require(script.Parent.VRControllerModel)
local SplashScreenManager = require(Parent.SplashScreenManager).SplashScreenManager
local SafetyBubbleModule = require(script.Parent.SafetyBubble)
local T = {}
local T1 = {}
local Guid = game:GetService("HttpService"):GenerateGUID(true)
local Module = {
	LaserPointer = nil,
	ControllerModelsEnabled = false,
	LeftControllerModel = nil,
	RightControllerModel = nil,
	isFPSAtTarget = SplashScreenManager.isFPSAtTarget(),
	SafetyBubble = nil,
	IsFirstPerson = false
}
StarterGui:RegisterSetCore("VRLaserPointerMode", function(p1)
	-- upvalues: Module (copy), LaserPointerModule (copy)
	if not Module.LaserPointer then return end
	if p1 and tostring(p1) then
		Module.LaserPointer:setMode(LaserPointerModule.Mode[tostring(p1)] or LaserPointerModule.Mode.Disabled)
	end
end)

local function enableControllerModels(IsControllerModelsMatch)
	-- upvalues: Module (copy), VRControllerModelModule (copy)
	if IsControllerModelsMatch ~= Module.ControllerModelsEnabled then
		Module.ControllerModelsEnabled = IsControllerModelsMatch
		
		if IsControllerModelsMatch then
			if not Module.LeftControllerModel then
				Module.LeftControllerModel = VRControllerModelModule.new(Enum.UserCFrame.LeftHand)
			end
			Module.LeftControllerModel:setEnabled(true)
			
			if not Module.RightControllerModel then
				Module.RightControllerModel = VRControllerModelModule.new(Enum.UserCFrame.RightHand)
			end
			Module.RightControllerModel:setEnabled(true)
		else
			if Module.LeftControllerModel then
				Module.LeftControllerModel:setEnabled(false)
			end
			if Module.RightControllerModel then
				Module.RightControllerModel:setEnabled(false)
			end
		end
	end
end

StarterGui:RegisterSetCore("VREnableControllerModels", function(p1)
	-- upvalues: VRService (copy)
	if p1 then
		VRService.ControllerModels = Enum.VRControllerModelMode.Transparent
	else
		VRService.ControllerModels = Enum.VRControllerModelMode.Disabled
	end
end)
VRService:GetPropertyChangedSignal("ControllerModels"):Connect(function()
	-- upvalues: enableControllerModels (copy), VRService (copy)
	enableControllerModels(VRService.ControllerModels == Enum.VRControllerModelMode.Transparent)
end)
local CurrentTime = tick()

local function onRenderSteppedLast()
	-- upvalues: CurrentTime (ref), Module (copy)
	local CurrentTime1 = tick()
	local CurrentTimeDelta = CurrentTime1 - CurrentTime
	CurrentTime = CurrentTime1
	
	if Module.LaserPointer then
		Module.LaserPointer:update(CurrentTimeDelta)
	end
	if Module.LeftControllerModel then
		Module.LeftControllerModel:update(CurrentTimeDelta)
	end
	if Module.RightControllerModel then
		Module.RightControllerModel:update(CurrentTimeDelta)
	end
	if Module.SafetyBubble then
		Module.SafetyBubble:update(CurrentTimeDelta)
	end
end

local function onCameraCFrameChanged()
	-- upvalues: Module (copy)
	if Module.LaserPointer then
		Module.LaserPointer:update(0)
	end
	if Module.LeftControllerModel then
		Module.LeftControllerModel:update(0)
	end
	if Module.RightControllerModel then
		Module.RightControllerModel:update(0)
	end
end

local Connection = nil
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	-- upvalues: Connection (ref), onCameraCFrameChanged (copy)
	if Connection then
		Connection:disconnect()
	end
	if workspace.CurrentCamera then
		Connection = workspace.CurrentCamera:GetPropertyChangedSignal("CFrame"):Connect(onCameraCFrameChanged)
	end
end)

if Connection then
	Connection:disconnect()
end
if workspace.CurrentCamera then
	Connection = workspace.CurrentCamera:GetPropertyChangedSignal("CFrame"):Connect(onCameraCFrameChanged)
end
local function onVREnabledChanged()
	-- upvalues: VRService (copy), UserInputService (copy), Module (copy), LaserPointerModule (copy), enableControllerModels (copy), RunService (copy), Guid (copy), onRenderSteppedLast (copy), SafetyBubbleModule (copy), ContextActionService (copy)
	if VRService.VREnabled then
		UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
		UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide
		
		if not Module.LaserPointer then
			Module.LaserPointer = LaserPointerModule.new()
		end
		if Module.LaserPointer then
			if Module.isFPSAtTarget then
				Module.LaserPointer:setMode(LaserPointerModule.Mode.Navigation)
			else
				Module.LaserPointer:setMode(LaserPointerModule.Mode.Disabled)
			end
		end
		enableControllerModels(VRService.ControllerModels == Enum.VRControllerModelMode.Transparent)
		RunService:BindToRenderStep(Guid, Enum.RenderPriority.Last.Value, onRenderSteppedLast)
		
		if Module.LaserPointer then
			Module.LaserPointer:setForcePointer(true)
		end
		UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide
		Module.SafetyBubble = SafetyBubbleModule.new()
		ContextActionService:BindCoreActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2)
	else
		if Module.LaserPointer then
			Module.LaserPointer:setMode(LaserPointerModule.Mode.Disabled)
		end
		RunService:UnbindFromRenderStep(Guid)
	end
end

local function onVRSessionStateChanged()
	-- upvalues: VRService (copy), Module (copy), LaserPointerModule (copy), enableControllerModels (copy)
	if VRService.VRSessionState == Enum.VRSessionState.Focused then
		if Module.LaserPointer and Module.LaserPointer.Mode.Disabled then
			Module.LaserPointer:setMode(LaserPointerModule.Mode.Navigation)
			enableControllerModels(VRService.ControllerModels == Enum.VRControllerModelMode.Transparent)
		end
		if not Module.ControllerModelsEnabled then
			enableControllerModels(VRService.ControllerModels == Enum.VRControllerModelMode.Transparent)
		end
	else
		if Module.LaserPointer and Module.LaserPointer.Mode.Navigation then
			Module.LaserPointer:setMode(LaserPointerModule.Mode.Disabled)
		end
		if Module.ControllerModelsEnabled and Module.ControllerModelsEnabled ~= false then
			Module.ControllerModelsEnabled = false
			
			if Module.LeftControllerModel then
				Module.LeftControllerModel:setEnabled(false)
			end
			if Module.RightControllerModel then
				Module.RightControllerModel:setEnabled(false)
			end
		end
	end
end

local function onVRPropertyChanged(Property)
	-- upvalues: onVREnabledChanged (copy), onVRSessionStateChanged (copy)
	if Property == "VREnabled" then
		onVREnabledChanged()
		
		return
	end
	if Property == "VRSessionState" then
		onVRSessionStateChanged()
	end
end

onVREnabledChanged()
VRService.Changed:connect(onVRPropertyChanged)

function Module:RegisterModule(p1)
	-- upvalues: T (copy)
	T[p1.ModuleName] = p1
end

function Module:GetModule(p1)
	-- upvalues: T (copy)
	return T[p1]
end

function Module:IsModuleOpened(p1): boolean
	-- upvalues: T1 (copy)
	return T1[p1] ~= nil
end

function Module:GetOpenedModules()
	-- upvalues: T1 (copy)
	local List = {}
	
	for _, Value in pairs(T1) do
		table.insert(List, Value)
	end
	return List
end

Module.ModuleOpened = CreateFunction("BindableEvent")({ Name = "VRModuleOpened" })

function Module:FireModuleOpened(Key)
	-- upvalues: T (copy), T1 (copy), Module (copy)
	if not T[Key] then
		error("Tried to open module that is not registered: " .. Key)
	end
	if T1[Key] ~= T[Key] then
		T1[Key] = T[Key]
		Module.ModuleOpened:Fire(Key)
	end
end

Module.ModuleClosed = CreateFunction("BindableEvent")({ Name = "VRModuleClosed" })

function Module:FireModuleClosed(Key)
	-- upvalues: T (copy), T1 (copy), Module (copy)
	if not T[Key] then
		error("Tried to close module that is not registered: " .. Key)
	end
	if T1[Key] ~= nil then
		T1[Key] = nil
		Module.ModuleClosed:Fire(Key)
	end
end

function Module:KeepVRTopbarOpen(): boolean
	-- upvalues: T1 (copy)
	for _, Value in pairs(T1) do
		if Value.KeepVRTopbarOpen then
			return true
		end
	end
	return false
end

Module.ShowHighlightedLeaveGameIcon = false
Module.ShowHighlightedLeaveGameIconToggled = CreateFunction("BindableEvent")({ Name = "ShowHighlightedLeaveGameIconToggled" })

function Module:SetShowHighlightedLeaveGameIconToggled(ShowHighlightedLeaveGameIcon)
	-- upvalues: Module (copy)
	if Module.ShowHighlightedLeaveGameIcon ~= ShowHighlightedLeaveGameIcon then
		Module.ShowHighlightedLeaveGameIcon = ShowHighlightedLeaveGameIcon
		Module.ShowHighlightedLeaveGameIconToggled:Fire()
	end
end

Module.ShowTopBar = true
Module.ShowMoreMenu = false
Module.ShowTopBarChanged = CreateFunction("BindableEvent")({ Name = "ShowTopBarChanged" })
Module.ShowMoreMenuChanged = CreateFunction("BindableEvent")({ Name = "ShowMoreMenuChanged" })

function Module:SetShowTopBar(ShowTopBar)
	-- upvalues: Module (copy)
	if Module.ShowTopBar ~= ShowTopBar then
		Module.ShowTopBar = ShowTopBar
		Module.ShowTopBarChanged:Fire()
	end
end

function Module:SetShowMoreMenu(ShowMoreMenu)
	-- upvalues: Module (copy)
	if Module.ShowMoreMenu ~= ShowMoreMenu then
		Module.ShowMoreMenu = ShowMoreMenu
		Module.ShowMoreMenuChanged:Fire()
	end
end

function Module:ToggleSafetyBubble()
	-- upvalues: Module (copy)
	if Module.SafetyBubble then
		Module.SafetyBubble:ToggleEnabled()
	end
end

function Module:GetControllerModel(UserCFrame)
	-- upvalues: Module (copy)
	return if UserCFrame == Enum.UserCFrame.LeftHand then Module.LeftControllerModel elseif UserCFrame == Enum.UserCFrame.RightHand then Module.RightControllerModel else nil
end

function Module:GetControllerButtonPosition(p1)
	-- upvalues: Module (copy)
	return Module.LeftControllerModel and Module.LeftControllerModel:getButtonPosition(p1), Module.RightControllerModel and Module.RightControllerModel:getButtonPosition(p1)
end

SplashScreenManager.addStatusChangeListener(function(IsFPSAtTarget)
	-- upvalues: Module (copy), onVREnabledChanged (copy)
	Module.isFPSAtTarget = IsFPSAtTarget
	onVREnabledChanged()
end)

return Module
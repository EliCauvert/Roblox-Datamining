-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local Parent = script.Parent.Parent
local _ = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local FFlagExpChatTextChannelWindowFixLayerCollectorGeometryModule = require(script.Parent.Flags.FFlagExpChatTextChannelWindowFixLayerCollectorGeometry)
local CreateLayerCollectorOverlayModule = require(script.Parent.createLayerCollectorOverlay)
local ExpChatTextChannelWindowMinWidth = game:DefineFastInt("ExpChatTextChannelWindowMinWidth", 200)
local ExpChatTextChannelWindowMinHeight = game:DefineFastInt("ExpChatTextChannelWindowMinHeight", 200)
local T = {}

local function getEffectiveAdornee(ScreenGui) --[[ Line: 21 | Recovered 2 calls inlined by the compiler ]]
	if ScreenGui.Adornee == nil then
		local Parent = ScreenGui.Parent
		
		return if Parent and Parent:IsA("BasePart") then Parent else nil
	else
		return ScreenGui.Adornee
	end
end

local function createOverlay(Frame, ScreenGui)
	-- upvalues: CoreGui (copy), getEffectiveAdornee (copy)
	if ScreenGui and ScreenGui:IsA("SurfaceGui") then
		local SurfaceGui = Instance.new("SurfaceGui")
		SurfaceGui.Name = "TextChannelWindowOverlay_" .. Frame.Name
		SurfaceGui.ResetOnSpawn = false
		local EffectiveAdornee = getEffectiveAdornee(ScreenGui)
		SurfaceGui.Adornee = EffectiveAdornee
		SurfaceGui.Face = ScreenGui.Face
		SurfaceGui.SizingMode = ScreenGui.SizingMode
		SurfaceGui.CanvasSize = ScreenGui.CanvasSize
		SurfaceGui.Parent = CoreGui
		
		return SurfaceGui
	else
		local ScreenGui1 = Instance.new("ScreenGui")
		ScreenGui1.Name = "TextChannelWindowOverlay_" .. Frame.Name
		ScreenGui1.ResetOnSpawn = false
		
		if ScreenGui and ScreenGui:IsA("ScreenGui") then
			ScreenGui1.IgnoreGuiInset = ScreenGui.IgnoreGuiInset
			ScreenGui1.DisplayOrder = -1
			ScreenGui1.ZIndexBehavior = ScreenGui.ZIndexBehavior
		else
			ScreenGui1.IgnoreGuiInset = true
			ScreenGui1.DisplayOrder = -1
			ScreenGui1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		end
		ScreenGui1.Parent = CoreGui
		
		return ScreenGui1
	end
end

local function connectGuiObjectSync(Frame: Frame, Frame1, _, List)
	local function syncTransform()
		-- upvalues: Frame1 (copy), Frame (copy)
		Frame1.Position = UDim2.fromOffset(Frame.AbsolutePosition.X, Frame.AbsolutePosition.Y)
		Frame1.Size = UDim2.fromOffset(Frame.AbsoluteSize.X, Frame.AbsoluteSize.Y)
		Frame1.Rotation = Frame.Rotation
	end
	
	table.insert(List, Frame:GetPropertyChangedSignal("AbsolutePosition"):Connect(syncTransform))
	table.insert(List, Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncTransform))
	table.insert(List, Frame:GetPropertyChangedSignal("Rotation"):Connect(syncTransform))
end

local function connectSurfaceGuiSync(Object, ScrollFrame, List)
	-- upvalues: getEffectiveAdornee (copy)
	local function syncAdornee()
		-- upvalues: ScrollFrame (copy), Object (copy), getEffectiveAdornee (upval)
		local EffectiveAdornee = getEffectiveAdornee(Object)
		ScrollFrame.Adornee = EffectiveAdornee
	end
	
	table.insert(List, Object:GetPropertyChangedSignal("Adornee"):Connect(syncAdornee))
	table.insert(List, Object:GetPropertyChangedSignal("Parent"):Connect(syncAdornee))
	table.insert(List, Object:GetPropertyChangedSignal("Face"):Connect(function()
		-- upvalues: ScrollFrame (copy), Object (copy)
		ScrollFrame.Face = Object.Face
	end))
	table.insert(List, Object:GetPropertyChangedSignal("SizingMode"):Connect(function()
		-- upvalues: ScrollFrame (copy), Object (copy)
		ScrollFrame.SizingMode = Object.SizingMode
	end))
	table.insert(List, Object:GetPropertyChangedSignal("CanvasSize"):Connect(function()
		-- upvalues: ScrollFrame (copy), Object (copy)
		ScrollFrame.CanvasSize = Object.CanvasSize
	end))
end

local function connectScreenGuiSync(ScreenGui, ScreenGui1, List)
	table.insert(List, ScreenGui:GetPropertyChangedSignal("IgnoreGuiInset"):Connect(function()
		-- upvalues: ScreenGui1 (copy), ScreenGui (copy)
		ScreenGui1.IgnoreGuiInset = ScreenGui.IgnoreGuiInset
	end))
	table.insert(List, ScreenGui:GetPropertyChangedSignal("ZIndexBehavior"):Connect(function()
		-- upvalues: ScreenGui1 (copy), ScreenGui (copy)
		ScreenGui1.ZIndexBehavior = ScreenGui.ZIndexBehavior
	end))
end

local function connectLayerCollectorSync(Object, CreateResult, Connections) --[[ Line: 122 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: connectSurfaceGuiSync (copy), connectScreenGuiSync (copy)
	if Object == nil then return end
	if Object:IsA("SurfaceGui") then
		connectSurfaceGuiSync(Object, CreateResult, Connections)
		
		return
	end
	if Object:IsA("ScreenGui") then
		connectScreenGuiSync(Object, CreateResult, Connections)
	end
end

local function doMount(Frame: Frame, p1)
	-- upvalues: T (copy), FFlagExpChatTextChannelWindowFixLayerCollectorGeometryModule (copy), CreateLayerCollectorOverlayModule (copy), createOverlay (copy), ReactRobloxModule (copy), connectGuiObjectSync (copy), connectSurfaceGuiSync (copy), connectScreenGuiSync (copy), ExpChatTextChannelWindowMinWidth (copy), ExpChatTextChannelWindowMinHeight (copy), connectLayerCollectorSync (copy)
	if not Frame:IsA("TextChannelWindow") then
		return nil
	end
	if T[Frame] then
		return nil
	end
	local LayerCollector = Frame:FindFirstAncestorWhichIsA("LayerCollector")
	
	if LayerCollector and not LayerCollector:IsA("ScreenGui") and not LayerCollector:IsA("SurfaceGui") then
		return nil
	end
	local NewCreateLayerCollectorOverlay = if FFlagExpChatTextChannelWindowFixLayerCollectorGeometryModule then CreateLayerCollectorOverlayModule.create(Frame, LayerCollector) else createOverlay(Frame, LayerCollector)
	local Frame1 = Instance.new("Frame")
	Frame1.BackgroundTransparency = 1
	Frame1.Position = UDim2.fromOffset(Frame.AbsolutePosition.X, Frame.AbsolutePosition.Y)
	Frame1.Size = UDim2.fromOffset(Frame.AbsoluteSize.X, Frame.AbsoluteSize.Y)
	Frame1.Rotation = Frame.Rotation
	Frame1.Parent = NewCreateLayerCollectorOverlay
	local Root = ReactRobloxModule.createRoot(Frame1)
	Root:render(p1)
	local Connections = {}
	connectGuiObjectSync(Frame, Frame1, NewCreateLayerCollectorOverlay, Connections)
	
	if FFlagExpChatTextChannelWindowFixLayerCollectorGeometryModule then
		CreateLayerCollectorOverlayModule.connect(LayerCollector, NewCreateLayerCollectorOverlay, Connections)
	else
		connectLayerCollectorSync(LayerCollector, NewCreateLayerCollectorOverlay, Connections)
	end
	local function updateEnabled() --[[ Line: 175 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: NewCreateLayerCollectorOverlay (copy), Frame (copy), Frame (copy), ExpChatTextChannelWindowMinWidth (upval), ExpChatTextChannelWindowMinHeight (upval)
		NewCreateLayerCollectorOverlay.Enabled = Frame.IsRendering and (ExpChatTextChannelWindowMinWidth <= Frame.AbsoluteSize.X and ExpChatTextChannelWindowMinHeight <= Frame.AbsoluteSize.Y)
	end
	
	updateEnabled()
	table.insert(Connections, Frame:GetPropertyChangedSignal("IsRendering"):Connect(updateEnabled))
	table.insert(Connections, Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateEnabled))
	
	local function unmount()
		-- upvalues: Connections (copy), Root (copy), NewCreateLayerCollectorOverlay (copy), T (upval), Frame (copy)
		for _, Connection in Connections do
			Connection:Disconnect()
		end
		Root:unmount()
		NewCreateLayerCollectorOverlay:Destroy()
		T[Frame] = nil
	end
	
	table.insert(Connections, Frame.Destroying:Connect(unmount))
	T[Frame] = true
	
	return unmount
end

return function(Frame, p2)
	-- upvalues: StarterGui (copy), doMount (copy)
	return if Frame:IsDescendantOf(StarterGui) then nil else doMount(Frame, p2)
end
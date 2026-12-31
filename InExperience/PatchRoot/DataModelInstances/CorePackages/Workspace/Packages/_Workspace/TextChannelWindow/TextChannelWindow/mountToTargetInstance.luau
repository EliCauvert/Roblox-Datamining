local StarterGui = game:GetService("StarterGui")
local Parent = script.Parent.Parent
local _ = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local CreateLayerCollectorOverlayModule = require(script.Parent.createLayerCollectorOverlay)
local ExpChatTextChannelWindowMinWidth = game:DefineFastInt("ExpChatTextChannelWindowMinWidth", 200)
local ExpChatTextChannelWindowMinHeight = game:DefineFastInt("ExpChatTextChannelWindowMinHeight", 200)
local t = {}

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

local function doMount(Frame: Frame, p1)
	-- upvalues: t (copy), CreateLayerCollectorOverlayModule (copy), ReactRobloxModule (copy), connectGuiObjectSync (copy), ExpChatTextChannelWindowMinWidth (copy), ExpChatTextChannelWindowMinHeight (copy)
	if not Frame:IsA("TextChannelWindow") then
		return nil
	elseif t[Frame] then
		return nil
	else
		local LayerCollector = Frame:FindFirstAncestorWhichIsA("LayerCollector")
		
		if LayerCollector and not LayerCollector:IsA("ScreenGui") and not LayerCollector:IsA("SurfaceGui") then
			return nil
		else
			local NewCreateLayerCollectorOverlay = CreateLayerCollectorOverlayModule.create(Frame, LayerCollector)
			local Frame1 = Instance.new("Frame")
			Frame1.BackgroundTransparency = 1
			Frame1.Position = UDim2.fromOffset(Frame.AbsolutePosition.X, Frame.AbsolutePosition.Y)
			Frame1.Size = UDim2.fromOffset(Frame.AbsoluteSize.X, Frame.AbsoluteSize.Y)
			Frame1.Rotation = Frame.Rotation
			Frame1.Parent = NewCreateLayerCollectorOverlay
			local Root = ReactRobloxModule.createRoot(Frame1)
			Root:render(p1)
			local List = {}
			connectGuiObjectSync(Frame, Frame1, NewCreateLayerCollectorOverlay, List)
			CreateLayerCollectorOverlayModule.connect(LayerCollector, NewCreateLayerCollectorOverlay, List)
			
			local function updateEnabled()
				-- upvalues: NewCreateLayerCollectorOverlay (copy), Frame (copy), Frame (copy), ExpChatTextChannelWindowMinWidth (upval), ExpChatTextChannelWindowMinHeight (upval)
				NewCreateLayerCollectorOverlay.Enabled = Frame.IsRendering and (ExpChatTextChannelWindowMinWidth <= Frame.AbsoluteSize.X and ExpChatTextChannelWindowMinHeight <= Frame.AbsoluteSize.Y)
			end
			
			NewCreateLayerCollectorOverlay.Enabled = Frame.IsRendering and (ExpChatTextChannelWindowMinWidth <= Frame.AbsoluteSize.X and ExpChatTextChannelWindowMinHeight <= Frame.AbsoluteSize.Y)
			table.insert(List, Frame:GetPropertyChangedSignal("IsRendering"):Connect(updateEnabled))
			table.insert(List, Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateEnabled))
			
			local function unmount()
				-- upvalues: List (copy), Root (copy), NewCreateLayerCollectorOverlay (copy), t (upval), Frame (copy)
				for _, Connection in List do
					Connection:Disconnect()
				end
				Root:unmount()
				NewCreateLayerCollectorOverlay:Destroy()
				t[Frame] = nil
			end
			
			table.insert(List, Frame.Destroying:Connect(unmount))
			t[Frame] = true
			
			return unmount
		end
	end
end

return function(Frame, p2)
	-- upvalues: StarterGui (copy), doMount (copy)
	return if Frame:IsDescendantOf(StarterGui) then nil else doMount(Frame, p2)
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local _ = require(ViewRecyclerRoblox.Parent.ViewRecycler)
local ScrollbarOverlayModule = require(ViewRecyclerRoblox.RobloxAdapter.ScrollbarOverlay)

local function createFrame(Name, Parent) --[[ Line: 20 | Recovered 3 calls inlined by the compiler ]]
	local Frame = Instance.new("Frame")
	Frame.Name = Name
	Frame.Active = false
	Frame.BackgroundTransparency = 1
	Frame.BorderSizePixel = 0
	Frame.Selectable = false
	Frame.Parent = Parent
	
	return Frame
end

return {
	new = function(Frame: Frame, p1)
		-- upvalues: ScrollbarOverlayModule (copy), createFrame (copy)
		local ViewRecyclerOverlayContainer = Instance.new("Folder")
		ViewRecyclerOverlayContainer.Name = "ViewRecyclerOverlayContainer"
		local ViewRecyclerOverlayBounds = createFrame("ViewRecyclerOverlayBounds", ViewRecyclerOverlayContainer)
		ViewRecyclerOverlayBounds.Size = UDim2.fromScale(1, 1)
		local ViewRecyclerOverlayWindow = createFrame("ViewRecyclerOverlayWindow", ViewRecyclerOverlayBounds)
		local ViewRecyclerOverlay = createFrame("ViewRecyclerOverlay", ViewRecyclerOverlayWindow)
		ViewRecyclerOverlay.ClipsDescendants = true
		local ConnectResult = ScrollbarOverlayModule.connect(Frame, ViewRecyclerOverlay, p1)
		local Flag = false
		
		local function synchronize()
			-- upvalues: Flag (ref), ViewRecyclerOverlayContainer (copy), ViewRecyclerOverlayWindow (copy), Frame (copy), ViewRecyclerOverlayBounds (copy)
			if Flag or ViewRecyclerOverlayContainer.Parent == nil then return end
			ViewRecyclerOverlayWindow.Visible = Frame.Visible
			ViewRecyclerOverlayWindow.ZIndex = Frame.ZIndex + 1
			ViewRecyclerOverlayBounds.ZIndex = ViewRecyclerOverlayWindow.ZIndex
			local AbsoluteSize = ViewRecyclerOverlayBounds.AbsoluteSize
			
			if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then return end
			local AbsoluteSize1 = Frame.AbsoluteSize
			local AbsolutePositionDelta = Frame.AbsolutePosition - ViewRecyclerOverlayBounds.AbsolutePosition
			ViewRecyclerOverlayWindow.Size = UDim2.fromScale(AbsoluteSize1.X / AbsoluteSize.X, AbsoluteSize1.Y / AbsoluteSize.Y)
			local AbsolutePositionDelta1 = Frame.AbsolutePosition - ViewRecyclerOverlayWindow.AbsolutePosition
			
			if math.abs(AbsolutePositionDelta1.X) >= 0.5 or math.abs(AbsolutePositionDelta1.Y) >= 0.5 then
				ViewRecyclerOverlayWindow.Position = UDim2.fromScale(AbsolutePositionDelta.X / AbsoluteSize.X, AbsolutePositionDelta.Y / AbsoluteSize.Y)
			end
		end
		
		local Connections = {
			Frame:GetPropertyChangedSignal("AbsolutePosition"):Connect(synchronize),
			Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(synchronize),
			Frame:GetPropertyChangedSignal("Visible"):Connect(synchronize),
			Frame:GetPropertyChangedSignal("ZIndex"):Connect(synchronize),
			Frame:GetPropertyChangedSignal("Parent"):Connect(function()
				-- upvalues: Flag (ref), ViewRecyclerOverlayContainer (copy), Frame (copy), synchronize (copy)
				if not Flag then
					ViewRecyclerOverlayContainer.Parent = Frame.Parent
					synchronize()
				end
			end),
			ViewRecyclerOverlayWindow:GetPropertyChangedSignal("AbsolutePosition"):Connect(synchronize),
			ViewRecyclerOverlayBounds:GetPropertyChangedSignal("AbsoluteSize"):Connect(synchronize)
		}
		
		if not Flag then
			ViewRecyclerOverlayContainer.Parent = Frame.Parent
			synchronize()
		end
		return table.freeze({
			overlay = ViewRecyclerOverlay,
			destroy = function()
				-- upvalues: Flag (ref), Connections (copy), ConnectResult (copy), ViewRecyclerOverlayContainer (copy)
				if Flag then return end
				Flag = true
				
				for _, Connection in Connections do
					Connection:Disconnect()
				end
				ConnectResult()
				ViewRecyclerOverlayContainer:Destroy()
			end
		})
	end
}
local Parent = script.Parent.Parent.Parent
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local ReactModule = require(Parent.Parent.React)
local GetScene3DViewerStoreModule = require(Parent.Stores.GetScene3DViewerStore)
local HoleFramingModule = require(Parent.Scene3DViewer.holeFraming)
local config = {
	position = Vector2.zero,
	size = Vector2.new(100000, 100000)
}

local function createGutterLayer(BackgroundColor3, BackgroundTransparency, DisplayOrder)
	-- upvalues: CoreGui (copy)
	local Scene3DBackdropGutters = Instance.new("ScreenGui")
	Scene3DBackdropGutters.Name = "Scene3DBackdropGutters"
	Scene3DBackdropGutters.DisplayOrder = DisplayOrder
	Scene3DBackdropGutters.ScreenInsets = Enum.ScreenInsets.None
	local Frames = {}
	
	for i = 1, 4 do
		local Frame = Instance.new("Frame")
		Frame.BorderSizePixel = 0
		Frame.BackgroundColor3 = BackgroundColor3
		Frame.BackgroundTransparency = BackgroundTransparency
		Frame.Visible = false
		Frame.Parent = Scene3DBackdropGutters
		Frames[i] = Frame
	end
	Scene3DBackdropGutters.Parent = CoreGui
	
	return Scene3DBackdropGutters, Frames
end

local function updateGutters(Current, Frame: Frame)
	-- upvalues: HoleFramingModule (copy)
	local BandsAroundResult = HoleFramingModule.bandsAround({
		position = Vector2.zero,
		size = Current.screenGui.AbsoluteSize
	}, {
		position = Frame.AbsolutePosition - Current.screenGui.AbsolutePosition,
		size = Frame.AbsoluteSize
	})
	
	for i, frame in Current.frames do
		local BandsAroundResultEntry = BandsAroundResult[i]
		frame.Visible = BandsAroundResultEntry ~= nil and (BandsAroundResultEntry.size.X > 0 and BandsAroundResultEntry.size.Y > 0)
		
		if BandsAroundResultEntry ~= nil then
			frame.Position = UDim2.fromOffset(BandsAroundResultEntry.position.X, BandsAroundResultEntry.position.Y)
			frame.Size = UDim2.fromOffset(math.max(BandsAroundResultEntry.size.X, 0), (math.max(BandsAroundResultEntry.size.Y, 0)))
		end
	end
end

local function createBand(p1, p2, p3)
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		BackgroundColor3 = p1.color,
		BackgroundTransparency = p1.transparency,
		Visible = p2:map(function(p4): boolean
			-- upvalues: p3 (copy)
			return p4[p3] ~= nil
		end),
		Position = p2:map(function(p4): UDim2
			-- upvalues: p3 (copy)
			local v1 = p4[p3]
			
			return if v1 == nil then UDim2.new() else UDim2.fromOffset(v1.position.X, v1.position.Y)
		end),
		Size = p2:map(function(p4): UDim2
			-- upvalues: p3 (copy)
			local v1 = p4[p3]
			
			return if v1 == nil then UDim2.new() else UDim2.fromOffset(math.max(v1.size.X, 0), (math.max(v1.size.Y, 0)))
		end)
	})
end

return function(p1)
	-- upvalues: ReactModule (copy), config (copy), createGutterLayer (copy), RunService (copy), updateGutters (copy), GetScene3DViewerStoreModule (copy), HoleFramingModule (copy), createBand (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding({ config })
	local UseRefResult1 = ReactModule.useRef(nil)
	local Color = p1.color
	local Transparency = p1.transparency
	local DisplayOrder = p1.displayOrder
	ReactModule.useEffect(function()
		-- upvalues: createGutterLayer (upval), Color (copy), Transparency (copy), DisplayOrder (copy), UseRefResult1 (copy)
		local GutterLayer, GutterLayer2 = createGutterLayer(Color, Transparency, DisplayOrder)
		UseRefResult1.current = { screenGui = GutterLayer, frames = GutterLayer2 }
		
		return function()
			-- upvalues: UseRefResult1 (upval), GutterLayer (copy)
			UseRefResult1.current = nil
			GutterLayer:Destroy()
		end
	end, { Color, Transparency, DisplayOrder })
	ReactModule.useEffect(function()
		-- upvalues: RunService (upval), UseRefResult (copy), UseRefResult1 (copy), updateGutters (upval), GetScene3DViewerStoreModule (upval), UseBindingResult2 (copy), HoleFramingModule (upval)
		local RenderSteppedConnection = RunService.RenderStepped:Connect(function()
			-- upvalues: UseRefResult (upval), UseRefResult1 (upval), updateGutters (upval), GetScene3DViewerStoreModule (upval), UseBindingResult2 (upval), HoleFramingModule (upval)
			local Current = UseRefResult.current
			
			if Current == nil then return end
			local Current1 = UseRefResult1.current
			
			if Current1 ~= nil then
				updateGutters(Current1, Current)
			end
			local config = { position = Vector2.zero, size = Current.AbsoluteSize }
			local ActiveViewer = GetScene3DViewerStoreModule(false).getActiveViewer(false)
			local Hole = if ActiveViewer == nil then nil else ActiveViewer.hole
			UseBindingResult2(HoleFramingModule.bandsAround(config, if Hole == nil or Hole.Parent == nil then nil else {
				position = Hole.AbsolutePosition - Current.AbsolutePosition,
				size = Hole.AbsoluteSize
			}))
		end)
		
		return function()
			-- upvalues: RenderSteppedConnection (copy)
			RenderSteppedConnection:Disconnect()
		end
	end, {})
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = p1.ZIndex,
		ref = UseRefResult
	}, {
		Top = createBand(p1, UseBindingResult, 1),
		Bottom = createBand(p1, UseBindingResult, 2),
		Left = createBand(p1, UseBindingResult, 3),
		Right = createBand(p1, UseBindingResult, 4)
	})
end
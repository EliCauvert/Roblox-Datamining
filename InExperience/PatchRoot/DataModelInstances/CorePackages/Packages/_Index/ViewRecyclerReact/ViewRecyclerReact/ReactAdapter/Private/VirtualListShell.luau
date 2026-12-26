-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ViewRecyclerModule = require(ViewRecyclerReact.Parent.ViewRecycler)
local ViewRecyclerRobloxModule = require(ViewRecyclerReact.Parent.ViewRecyclerRoblox)
local Axis = ViewRecyclerModule.Axis
local ReactModule = require(ViewRecyclerReact.Parent.React)
local ScrollbarOverlay = ViewRecyclerRobloxModule.Internal.ScrollbarOverlay
local CreateElementFunction = ReactModule.createElement

return function(p1)
	-- upvalues: ReactModule (copy), ScrollbarOverlay (copy), Axis (copy), CreateElementFunction (copy)
	local UseRefResult = ReactModule.useRef(nil)
	
	local function refreshScrollBar() --[[ Line: 23 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: UseRefResult (copy), p1 (copy), ScrollbarOverlay (upval)
		local CurrentFunction: () -> () = UseRefResult.current
		
		if CurrentFunction ~= nil then
			UseRefResult.current = nil
			CurrentFunction()
		end
		local Current = p1.internalRef.current
		local Current1 = p1.viewportOverlayRef.current
		
		if Current ~= nil and Current1 ~= nil then
			UseRefResult.current = ScrollbarOverlay.connect(Current, Current1, p1.axis)
		end
	end
	
	local Map = {
		Size = UDim2.fromScale(1, 1),
		ScrollingDirection = if p1.axis == Axis.X then Enum.ScrollingDirection.X else Enum.ScrollingDirection.Y,
		[ReactModule.Tag] = p1.tag
	}
	local Properties = { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }
	local Set = {
		CanvasSize = true,
		CanvasPosition = true,
		ref = true,
		[ReactModule.Tag] = true,
		[ReactModule.Change.AbsoluteWindowSize] = true,
		[ReactModule.Change.CanvasPosition] = true
	}
	
	if p1.scrollingFrameProps ~= nil then
		for i, ScrollingFrameProp in p1.scrollingFrameProps do
			if Map[i] ~= nil or Set[i] then
				error(`VirtualList: {tostring(i)} is already used by ViewRecycler`)
			end
			if i == "AnchorPoint" or i == "LayoutOrder" or i == "Position" or i == "Rotation" then
				Properties[i] = ScrollingFrameProp
			else
				Map[i] = ScrollingFrameProp
			end
		end
	end
	if Map.Visible ~= nil then
		Properties.Visible = Map.Visible
	end
	if Map.ZIndex ~= nil then
		Properties.ZIndex = Map.ZIndex
	end
	Map.ref = ReactModule.useCallback(function(Current)
		-- upvalues: p1 (copy), UseRefResult (copy), ScrollbarOverlay (upval), refreshScrollBar (copy)
		p1.internalRef.current = Current
		p1.onScrollingFrameChanged(Current)
		refreshScrollBar()
	end, {
		p1.axis,
		p1.internalRef,
		p1.onScrollingFrameChanged,
		p1.viewportOverlayRef
	})
	
	return CreateElementFunction("Frame", Properties, {
		ScrollingFrame = CreateElementFunction("ScrollingFrame", Map),
		ViewRecyclerOverlay = CreateElementFunction("Frame", {
			Active = false,
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			Name = "ViewRecyclerOverlay",
			Selectable = false,
			ZIndex = Map.ZIndex,
			ref = ReactModule.useCallback(function(Current)
				-- upvalues: p1 (copy), UseRefResult (copy), ScrollbarOverlay (upval), refreshScrollBar (copy)
				p1.viewportOverlayRef.current = Current
				p1.onViewportOverlayChanged(Current)
				refreshScrollBar()
			end, {
				p1.axis,
				p1.internalRef,
				p1.onViewportOverlayChanged,
				p1.viewportOverlayRef
			})
		})
	})
end
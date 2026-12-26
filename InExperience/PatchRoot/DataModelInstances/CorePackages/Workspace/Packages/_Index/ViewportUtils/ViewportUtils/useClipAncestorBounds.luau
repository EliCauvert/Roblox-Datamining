-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local Parent = script:FindFirstAncestor("ViewportUtils").Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local IntersectBoundsModule = require(script.Parent.intersectBounds)
local FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold = SharedFlagsModule.FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold
local FIntLuaAppViewportBoundsScreenSizeThreshold = SharedFlagsModule.FIntLuaAppViewportBoundsScreenSizeThreshold

local function getGuiAncestors(Current)
	local Parents = {}
	local Parent = Current.Parent
	while Parent and (Parent ~= game and Parent:IsA("GuiObject")) do
		table.insert(Parents, Parent)
		Parent = Parent.Parent
	end
	return Parents
end

local function computeBounds(Frame: Frame) --[[ Line: 30 | Recovered 1 call inlined by the compiler ]]
	local AbsolutePosition = Frame.AbsolutePosition
	
	return {
		min = AbsolutePosition,
		max = AbsolutePosition + Frame.AbsoluteSize
	}
end

local function computeClipBounds(Frames)
	-- upvalues: IntersectBoundsModule (copy), computeBounds (copy)
	local v1 = nil
	
	for _, Frame in Frames do
		if Frame.ClipsDescendants or Frame:GetStyled("ClipsDescendants") == true then
			local Bounds = computeBounds(Frame)
			
			if v1 then
				v1 = IntersectBoundsModule(v1, Bounds)
			else
				v1 = Bounds
			end
		end
	end
	return v1
end

return function(p1)
	-- upvalues: ReactModule (copy), computeClipBounds (copy), getGuiAncestors (copy), FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold (copy), FIntLuaAppViewportBoundsScreenSizeThreshold (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy), computeClipBounds (upval), getGuiAncestors (upval), FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold (upval), FIntLuaAppViewportBoundsScreenSizeThreshold (upval)
		local Current = if p1 then p1.current else nil
		
		if not Current then
			UseStateResult2(nil)
			
			return
		end
		local Connections = {}
		local Frames = {}
		local DeferredThread = nil
		
		local function cancelPendingUpdate() --[[ Line: 64 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: DeferredThread (ref)
			if DeferredThread then
				task.cancel(DeferredThread)
				DeferredThread = nil
			end
		end
		
		local function scheduleUpdateBounds()
			-- upvalues: DeferredThread (ref), UseStateResult2 (upval), computeClipBounds (upval), Frames (ref)
			if not DeferredThread then
				DeferredThread = task.defer(function()
					-- upvalues: DeferredThread (upval), UseStateResult2 (upval), computeClipBounds (upval), Frames (upval)
					DeferredThread = nil
					UseStateResult2((computeClipBounds(Frames)))
				end)
			end
		end
		
		local function disconnectAncestorConnections()
			-- upvalues: Connections (ref)
			for _, Connection in Connections do
				if Connection.Connected then
					Connection:Disconnect()
				end
			end
			Connections = {}
		end
		
		local function connectToAncestors()
			-- upvalues: DeferredThread (ref), disconnectAncestorConnections (copy), Frames (ref), getGuiAncestors (upval), Current (copy), UseStateResult2 (upval), computeClipBounds (upval), Connections (ref), connectToAncestors (copy), FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold (upval), FIntLuaAppViewportBoundsScreenSizeThreshold (upval), cancelPendingUpdate (copy)
			cancelPendingUpdate()
			disconnectAncestorConnections()
			Frames = getGuiAncestors(Current)
			UseStateResult2((computeClipBounds(Frames)))
			
			for _, Frame in Frames do
				local ClipsDescendantsPropertyChangedSignal = Frame:GetPropertyChangedSignal("ClipsDescendants")
				table.insert(Connections, ClipsDescendantsPropertyChangedSignal:Connect(connectToAncestors))
				local ClipsDescendantsStyledPropertyChangedSignal = Frame:GetStyledPropertyChangedSignal("ClipsDescendants")
				table.insert(Connections, ClipsDescendantsStyledPropertyChangedSignal:Connect(connectToAncestors))
				
				if Frame.ClipsDescendants or Frame:GetStyled("ClipsDescendants") == true then
					local AbsolutePosition = Frame.AbsolutePosition
					table.insert(Connections, Frame:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
						-- upvalues: Frame (copy), FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold (upval), AbsolutePosition (ref), DeferredThread (upval), UseStateResult2 (upval), computeClipBounds (upval), Frames (upval)
						local AbsolutePosition1 = Frame.AbsolutePosition
						local AbsolutePositionDelta = AbsolutePosition1 - AbsolutePosition
						
						if math.abs(AbsolutePositionDelta.X) < FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold and math.abs(AbsolutePositionDelta.Y) < FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold then return end
						AbsolutePosition = AbsolutePosition1
						
						if not DeferredThread then
							DeferredThread = task.defer(function()
								-- upvalues: DeferredThread (upval), UseStateResult2 (upval), computeClipBounds (upval), Frames (upval)
								DeferredThread = nil
								UseStateResult2((computeClipBounds(Frames)))
							end)
						end
					end))
					local AbsoluteSize = Frame.AbsoluteSize
					table.insert(Connections, Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
						-- upvalues: Frame (copy), FIntLuaAppViewportBoundsScreenSizeThreshold (upval), AbsoluteSize (ref), DeferredThread (upval), UseStateResult2 (upval), computeClipBounds (upval), Frames (upval)
						local AbsoluteSize1 = Frame.AbsoluteSize
						local AbsoluteSizeDelta = AbsoluteSize1 - AbsoluteSize
						
						if math.abs(AbsoluteSizeDelta.X) < FIntLuaAppViewportBoundsScreenSizeThreshold and math.abs(AbsoluteSizeDelta.Y) < FIntLuaAppViewportBoundsScreenSizeThreshold then return end
						AbsoluteSize = AbsoluteSize1
						
						if not DeferredThread then
							DeferredThread = task.defer(function()
								-- upvalues: DeferredThread (upval), UseStateResult2 (upval), computeClipBounds (upval), Frames (upval)
								DeferredThread = nil
								UseStateResult2((computeClipBounds(Frames)))
							end)
						end
					end))
				end
			end
		end
		
		connectToAncestors()
		local AncestryChangedConnection = Current.AncestryChanged:Connect(function()
			-- upvalues: connectToAncestors (copy)
			connectToAncestors()
		end)
		
		return function()
			-- upvalues: DeferredThread (ref), AncestryChangedConnection (copy), disconnectAncestorConnections (copy), cancelPendingUpdate (copy)
			cancelPendingUpdate()
			AncestryChangedConnection:Disconnect()
			disconnectAncestorConnections()
		end
	end, { p1 })
	
	return UseStateResult
end
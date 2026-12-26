-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local _ = require(ViewRecyclerRoblox.Parent.ViewRecycler)
local CanvasItemPlacerModule = require(ViewRecyclerRoblox.RobloxAdapter.CanvasItemPlacer)
local EndLimitFrameModule = require(ViewRecyclerRoblox.RobloxAdapter.EndLimitFrame)
local HostPresentationPhaseModule = require(ViewRecyclerRoblox.RobloxAdapter.HostPresentationPhase)

return {
	new = function(Configuration, Configuration1, Callback)
		-- upvalues: CanvasItemPlacerModule (copy), HostPresentationPhaseModule (copy), EndLimitFrameModule (copy), FFlagViewRecyclerReact084 (copy)
		local Tbl = {}
		
		local function releaseEndLimitFrame(p1) --[[ Line: 49 | Recovered 2 calls inlined by the compiler ]]
			local EndLimitFrame = p1.endLimitFrame
			
			if EndLimitFrame ~= nil then
				p1.endLimitFrame = nil
				EndLimitFrame.destroy()
			end
		end
		
		local function placeEndLimitFrame(p1, CanvasPlacement, Parent, ZIndex, OriginOffset) --[[ Line: 57 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: Configuration (ref)
			local OriginOffset1 = OriginOffset or 0
			p1.endLimitFrame.place(Parent, Configuration, (CanvasPlacement.mainAxisOffset or 0) + OriginOffset1, CanvasPlacement.mainAxisEndLimit + OriginOffset1, ZIndex)
			p1.originOffset = OriginOffset
		end
		
		local function getGeometry(p1, p2, p3)
			-- upvalues: CanvasItemPlacerModule (upval), Configuration (ref), Configuration1 (ref)
			local State = p1.state
			
			return CanvasItemPlacerModule.getGeometry(State.itemLayout, p2, Configuration, Configuration1 or State.index == nil, if p3 == nil then 0 else State.contentStartOffset + p3, p1.geometry)
		end
		
		return {
			place = function(Key, PlacerState, Geometry, State, IsNotHiddenMatch, Hidden): boolean
				-- upvalues: Tbl (copy), HostPresentationPhaseModule (upval), CanvasItemPlacerModule (upval), Configuration (ref), Configuration1 (ref), EndLimitFrameModule (upval), Callback (copy), releaseEndLimitFrame (copy), placeEndLimitFrame (copy)
				local CanvasPlacement = if IsNotHiddenMatch then State.canvasPlacement else State.viewportPlacement
				local Entry = Tbl[Key]
				
				if Entry == nil then
					Entry = {
						originOffset = nil,
						endLimitFrame = nil,
						placerState = PlacerState,
						state = State,
						geometry = {}
					}
					Tbl[Key] = Entry
				end
				Entry.placerState = PlacerState
				Entry.state = State
				local IsNotHiddenMatch1 = Hidden ~= HostPresentationPhaseModule.Hidden
				
				if CanvasPlacement.mainAxisEndLimit == nil then
					local CallbackResult = if IsNotHiddenMatch then Callback() else nil
					local State2 = Entry.state
					CanvasItemPlacerModule.place(Key, Geometry, CanvasItemPlacerModule.getGeometry(State2.itemLayout, CanvasPlacement, Configuration, Configuration1 or State2.index == nil, if CallbackResult == nil then 0 else State2.contentStartOffset + CallbackResult, Entry.geometry), PlacerState, IsNotHiddenMatch1)
					releaseEndLimitFrame(Entry)
					Entry.originOffset = CallbackResult
					
					return IsNotHiddenMatch1
				else
					local State1 = Entry.state
					local Geometry1 = CanvasItemPlacerModule.getGeometry(State1.itemLayout, {
						mainAxisOffset = 0,
						mainAxisLength = CanvasPlacement.mainAxisLength,
						zIndex = CanvasPlacement.zIndex
					}, Configuration, Configuration1 or State1.index == nil, 0, Entry.geometry)
					local EndLimitFrame = Entry.endLimitFrame or EndLimitFrameModule.new()
					Entry.endLimitFrame = EndLimitFrame
					CanvasItemPlacerModule.place(Key, EndLimitFrame.instance, Geometry1, PlacerState, IsNotHiddenMatch1)
					local ZIndex = Key.ZIndex
					local CallbackResult = if IsNotHiddenMatch then Callback() else nil
					placeEndLimitFrame(Entry, CanvasPlacement, Geometry, ZIndex, CallbackResult)
					
					return IsNotHiddenMatch1
				end
			end,
			remove = function(Key)
				-- upvalues: Tbl (copy), FFlagViewRecyclerReact084 (upval), releaseEndLimitFrame (copy)
				local Entry = Tbl[Key]
				
				if Entry ~= nil then
					Tbl[Key] = nil
					
					if FFlagViewRecyclerReact084 then
						local EndLimitFrame = Entry.endLimitFrame
						
						if EndLimitFrame ~= nil and Key.Parent == EndLimitFrame.instance then
							Key.Parent = EndLimitFrame.instance.Parent
						end
					end
					releaseEndLimitFrame(Entry)
				end
			end,
			setConfiguration = function(Value, Value1)
				-- upvalues: Configuration (ref), Configuration1 (ref)
				Configuration = Value
				Configuration1 = Value1
			end,
			setOriginOffset = function(OriginOffset)
				-- upvalues: Tbl (copy), Configuration (ref), CanvasItemPlacerModule (upval), Configuration1 (ref), placeEndLimitFrame (copy)
				for i, Value in Tbl do
					if Value.originOffset ~= nil and Value.originOffset ~= OriginOffset then
						local EndLimitFrame = Value.endLimitFrame
						
						if EndLimitFrame == nil then
							local State = Value.state
							CanvasItemPlacerModule.updatePosition(i, CanvasItemPlacerModule.getGeometry(State.itemLayout, Value.state.canvasPlacement, Configuration, Configuration1 or State.index == nil, if OriginOffset == nil then 0 else State.contentStartOffset + OriginOffset, Value.geometry), Value.placerState)
							Value.originOffset = OriginOffset
						else
							local CanvasPlacement = Value.state.canvasPlacement
							placeEndLimitFrame(Value, CanvasPlacement, EndLimitFrame.instance.Parent, i.ZIndex, OriginOffset)
						end
					end
				end
			end,
			destroy = function()
				-- upvalues: Tbl (copy)
				for _, Value in Tbl do
					local EndLimitFrame = Value.endLimitFrame
					
					if EndLimitFrame ~= nil then
						Value.endLimitFrame = nil
						EndLimitFrame.destroy()
					end
				end
				table.clear(Tbl)
			end
		}
	end
}
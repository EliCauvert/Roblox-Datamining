-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local _ = require(ViewRecyclerRoblox.Parent.ViewRecycler)
local SlotGeometryModule = require(ViewRecyclerRoblox.RobloxAdapter.SlotGeometry)

local function resetAppliedState(State) --[[ Line: 41 | Recovered 3 calls inlined by the compiler ]]
	State.anchorPointInitialized = false
	State.position = nil
	State.size = nil
	State.automaticSize = nil
	State.visible = nil
	State.zIndex = nil
end

local Module = {
	createState = function()
		return {
			unpinnedZIndex = nil,
			parent = nil,
			anchorPointInitialized = false,
			position = nil,
			size = nil,
			automaticSize = nil,
			visible = nil,
			zIndex = nil
		}
	end,
	getGeometry = function(p1, p2, p3, p4, p5: number, p6)
		-- upvalues: SlotGeometryModule (copy)
		if p2.mainAxisOffset ~= nil then
			p1 = {
				startOffset = p2.mainAxisOffset,
				length = p2.mainAxisLength or p1.length
			}
			p5 = 0
		end
		local GetResult, GetResult2 = SlotGeometryModule.get(p1, p3, p4, p5)
		local p7 = p6 or {}
		p7.position = GetResult
		p7.size = GetResult2
		p7.automaticSize = SlotGeometryModule.getAutomaticSize(p3, p4)
		p7.zIndexOffset = p2.zIndex
		
		return p7
	end,
	place = function(p1, Parent, State, State1, Visible): number
		-- upvalues: resetAppliedState (copy)
		local Count = 0
		
		if p1.Parent ~= Parent or State1.parent ~= Parent then
			if p1.Parent ~= Parent then
				p1.Parent = Parent
				Count += 1
			end
			State1.parent = Parent
			resetAppliedState(State1)
		end
		if not State1.anchorPointInitialized then
			p1.AnchorPoint = Vector2.zero
			State1.anchorPointInitialized = true
			Count += 1
		end
		if State1.position ~= State.position then
			p1.Position = State.position
			State1.position = State.position
			Count += 1
		end
		if State1.size ~= State.size then
			p1.Size = State.size
			State1.size = State.size
			Count += 1
		end
		if State1.automaticSize ~= State.automaticSize then
			p1.AutomaticSize = State.automaticSize
			State1.automaticSize = State.automaticSize
			Count += 1
		end
		if State1.visible ~= Visible then
			p1.Visible = Visible
			State1.visible = Visible
			Count += 1
		end
		local ZIndex = nil
		local ZIndexOffset = State.zIndexOffset
		
		if ZIndexOffset == nil then
			if State1.unpinnedZIndex ~= nil then
				ZIndex = State1.unpinnedZIndex
				State1.unpinnedZIndex = nil
			end
		else
			if State1.unpinnedZIndex == nil then
				State1.unpinnedZIndex = p1.ZIndex
			end
			ZIndex = State1.unpinnedZIndex + ZIndexOffset
		end
		if ZIndex == nil or State1.zIndex == ZIndex then
			if ZIndex == nil then
				State1.zIndex = p1.ZIndex
			end
			return Count
		else
			p1.ZIndex = ZIndex
			State1.zIndex = ZIndex
			Count += 1
			
			return Count
		end
	end,
	updatePosition = function(p1, p2, p3): boolean
		if p3.position == p2.position then
			return false
		else
			p1.Position = p2.position
			p3.position = p2.position
			
			return true
		end
	end,
	hide = function(p1, p2)
		if p2.visible ~= false then
			p1.Visible = false
			p2.visible = false
		end
	end
}

if FFlagViewRecyclerReact084 then
	function Module.release(p1, State): number
		-- upvalues: resetAppliedState (copy)
		local Count = 0
		
		if State.unpinnedZIndex ~= nil then
			if p1.ZIndex ~= State.unpinnedZIndex then
				p1.ZIndex = State.unpinnedZIndex
				Count += 1
			end
			State.unpinnedZIndex = nil
		end
		if p1.Visible then
			p1.Visible = false
			Count += 1
		end
		State.parent = nil
		resetAppliedState(State)
		
		return Count
	end
end
function Module.detach(Frame, State)
	-- upvalues: FFlagViewRecyclerReact084 (copy), Module (copy), resetAppliedState (copy)
	local ReleaseResult = nil
	if FFlagViewRecyclerReact084 then
		ReleaseResult = Module.release(Frame, State)
	else
		ReleaseResult = 0
		
		if State.unpinnedZIndex ~= nil then
			if Frame.ZIndex ~= State.unpinnedZIndex then
				Frame.ZIndex = State.unpinnedZIndex
				ReleaseResult += 1
			end
			State.unpinnedZIndex = nil
		end
		if Frame.Visible then
			Frame.Visible = false
			ReleaseResult += 1
		end
	end
	if Frame.Parent ~= nil then
		Frame.Parent = nil
		ReleaseResult += 1
	end
	if not FFlagViewRecyclerReact084 then
		State.parent = nil
		resetAppliedState(State)
	end
	return ReleaseResult
end

if not FFlagViewRecyclerReact084 then
	function Module.detachForTransfer(Frame, p1)
		-- upvalues: Module (copy)
		local DetachResult = Module.detach(Frame, p1)
		
		if Frame.Position ~= UDim2.new() then
			Frame.Position = UDim2.new()
			DetachResult += 1
		end
		if Frame.Size ~= UDim2.new() then
			Frame.Size = UDim2.new()
			DetachResult += 1
		end
		if Frame.AutomaticSize ~= Enum.AutomaticSize.None then
			Frame.AutomaticSize = Enum.AutomaticSize.None
			DetachResult += 1
		end
		return DetachResult
	end
end
return Module
local SelectionModule = require(script.Parent.Parent.Selection)

local function endRequest(p1, Request, p2)
	-- upvalues: SelectionModule (copy)
	if p1.getRequest(false) ~= Request then return end
	for _, connection in Request.connections do
		connection:Disconnect()
	end
	table.clear(Request.connections)
	
	if not p2 and Request.isHeldRemoval and not SelectionModule.isLive(p1.selection.live()) then
		p1.isRemovedPending = true
	end
	p1.cancelFocusInto(Request.target)
	p1.setRequest(nil)
	
	if Request.onEnded then
		Request.onEnded(p2)
	end
end

local function _(p3, p4)
	-- upvalues: SelectionModule (copy)
	return SelectionModule.isLiveInsideAny(p3.selection.live(), { p4.target })
end

local function tryLand(p3, Request)
	-- upvalues: SelectionModule (copy), endRequest (copy)
	if p3.getRequest(false) ~= Request or not SelectionModule.isLive(Request.target) then return end
	if SelectionModule.firstSelectable(Request.target) ~= nil then
		p3.focusInto(Request.target, function()
			-- upvalues: p3 (copy), Request (copy), SelectionModule (upval), endRequest (upval)
			if p3.getRequest(false) == Request and SelectionModule.isLiveInsideAny(p3.selection.live(), { Request.target }) then
				endRequest(p3, Request, true)
				p3.landedTarget = Request.target
			end
		end, function()
			-- upvalues: endRequest (upval), p3 (copy), Request (copy)
			endRequest(p3, Request, false)
		end)
		
		return
	end
end

return {
	apply = function(_, p3)
		-- upvalues: SelectionModule (copy)
		local Request = p3.request
		p3.isHeld = Request ~= nil and SelectionModule.isLive(Request.target)
	end,
	start = function(p3)
		-- upvalues: SelectionModule (copy), endRequest (copy)
		local LandedTarget = nil
		
		return p3.selection.onChanged(function(p4)
			-- upvalues: p3 (copy), LandedTarget (ref), SelectionModule (upval), endRequest (upval)
			local LandedTarget1 = p3.landedTarget
			
			if LandedTarget1 ~= nil and LandedTarget ~= LandedTarget1 and p4 ~= nil and SelectionModule.isLiveInsideAny(p4, { LandedTarget1 }) then
				LandedTarget = LandedTarget1
				
				return
			end
			LandedTarget = nil
			p3.landedTarget = nil
			local Request = p3.getRequest(false)
			
			if Request ~= nil and p4 ~= nil and not SelectionModule.isLiveInsideAny(p3.selection.live(), { Request.target }) then
				endRequest(p3, Request, false)
			end
		end)
	end,
	holding = function(p3)
		-- upvalues: SelectionModule (copy)
		return p3 ~= nil and SelectionModule.isLive(p3.target)
	end,
	request = function(p3, Target, OnEnded)
		-- upvalues: endRequest (copy), tryLand (copy), SelectionModule (copy)
		p3.landedTarget = nil
		local Request = p3.getRequest(false)
		
		if Request ~= nil then
			endRequest(p3, Request, false)
		end
		local Request1 = {
			isHeldRemoval = false,
			target = Target,
			onEnded = OnEnded,
			connections = {}
		}
		p3.setRequest(Request1)
		table.insert(Request1.connections, Target.DescendantAdded:Connect(function(Descendant)
			-- upvalues: tryLand (upval), p3 (copy), Request1 (copy)
			if Descendant:IsA("GuiObject") and Descendant.Selectable then
				tryLand(p3, Request1)
			end
		end))
		table.insert(Request1.connections, Target.AncestryChanged:Connect(function()
			-- upvalues: SelectionModule (upval), Target (copy), endRequest (upval), p3 (copy), Request1 (copy)
			if not SelectionModule.isLive(Target) then
				endRequest(p3, Request1, false)
			end
		end))
		tryLand(p3, Request1)
		
		return function()
			-- upvalues: endRequest (upval), p3 (copy), Request1 (copy)
			endRequest(p3, Request1, false)
		end
	end,
	cancel = function(p3)
		-- upvalues: endRequest (copy)
		p3.landedTarget = nil
		local Request = p3.getRequest(false)
		
		if Request ~= nil then
			endRequest(p3, Request, false)
		end
	end
}
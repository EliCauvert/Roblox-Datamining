local SelectionModule = require(script.Parent.Parent.Selection)
local AutoFocusGateModule = require(script.Parent.autoFocusGate)
local FocusRequestModule = require(script.Parent.focusRequest)

local function watchFirst(p1, Target)
	-- upvalues: SelectionModule (copy), AutoFocusGateModule (copy), FocusRequestModule (copy)
	local FirstWatch = p1.firstWatch
	
	if Target == FirstWatch.target then return end
	if FirstWatch.connection ~= nil then
		FirstWatch.connection:Disconnect()
		FirstWatch.connection = nil
	end
	FirstWatch.target = Target
	
	if Target ~= nil then
		FirstWatch.connection = Target.DescendantAdded:Connect(function(Descendant)
			-- upvalues: p1 (copy), Target (copy), SelectionModule (upval), AutoFocusGateModule (upval), FocusRequestModule (upval)
			if not Descendant:IsA("GuiObject") or not Descendant.Selectable then return end
			local LiveResult = p1.selection.live()
			
			if p1.lastOwner ~= nil and p1.lastTargets[1] == Target and LiveResult ~= nil and LiveResult == p1.selection.autoFocused and not SelectionModule.isLiveInsideAny(LiveResult, { Target }) and AutoFocusGateModule.atOnceTarget(p1, p1.lastOwner, p1.lastTargets, false) ~= nil and not FocusRequestModule.holding(p1.getRequest(false)) then
				p1.autoFocusInto(Target)
			end
		end)
		
		return
	end
end

return {
	apply = function(p1, p2)
		-- upvalues: SelectionModule (copy)
		local Selection = p2.selection
		
		if not p2.didMove and p2.shouldFocusAtOnce and Selection ~= nil and Selection == p1.selection.autoFocused and not SelectionModule.isLiveInsideAny(Selection, { p2.targets[1] }) then
			p1.autoFocusInto(p2.targets[1])
			p2.selection = p1.selection.live()
		end
	end,
	settle = function(p1, p2)
		-- upvalues: watchFirst (copy)
		watchFirst(p1, p2.targets[1])
	end,
	start = function(p1)
		return function()
			-- upvalues: p1 (copy)
			local FirstWatch = p1.firstWatch
			
			if FirstWatch.target == nil then return end
			if FirstWatch.connection ~= nil then
				FirstWatch.connection:Disconnect()
				FirstWatch.connection = nil
			end
			FirstWatch.target = nil
		end
	end
}
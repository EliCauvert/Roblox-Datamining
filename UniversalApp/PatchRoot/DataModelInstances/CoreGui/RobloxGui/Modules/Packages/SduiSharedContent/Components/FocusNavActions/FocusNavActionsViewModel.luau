local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetFocusManagerFunction = require(Parent.AppFocus.createFocusManager).getFocusManager
local SignalsModule = require(Parent.Signals)
local GuiService = game:GetService("GuiService")

return function(p1)
	-- upvalues: GetFocusManagerFunction (copy), SignalsModule (copy), GuiService (copy)
	local Service = GetFocusManagerFunction().service
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).focusNavActions.keys
	end)
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).focusNavActions.events
	end)
	
	local function _(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).guiObject
	end
	
	local Computed2 = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), GuiService (upval)
		local GuiObject = p1.inputs(p2).guiObject
		
		return if GuiObject then GuiObject else GuiService.SelectedCoreObject
	end)
	p1.whileAttached(function(p2)
		-- upvalues: Computed (copy), Computed1 (copy), Computed2 (copy), Service (copy)
		p2.effect(function(p3)
			-- upvalues: Computed (upval), Computed1 (upval), Computed2 (upval), Service (upval)
			local ComputedResult = Computed(p3)
			local ComputedResult1 = Computed1(p3)
			local ComputedResult2 = Computed2(p3)
			
			if ComputedResult2 == nil then return end
			Service:registerEventHandlers(ComputedResult2, ComputedResult1)
			Service:registerEventMap(ComputedResult2, ComputedResult)
			
			return function()
				-- upvalues: Service (upval), ComputedResult2 (copy), ComputedResult1 (copy), ComputedResult (copy)
				Service:deregisterEventHandlers(ComputedResult2, ComputedResult1)
				Service:deregisterEventMap(ComputedResult2, ComputedResult)
			end
		end)
	end)
	
	return {}
end
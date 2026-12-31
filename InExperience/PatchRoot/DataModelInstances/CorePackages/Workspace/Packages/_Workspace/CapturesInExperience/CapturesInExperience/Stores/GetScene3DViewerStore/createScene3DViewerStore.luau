local Parent = script.Parent.Parent.Parent
local SignalsModule = require(Parent.Parent.Signals)
local _ = require(Parent.Types)
local _ = require(Parent.Scene3DViewer.Types)

return function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	
	return {
		getShownCapture = Signal,
		getActiveViewer = Signal1,
		show = function(p1)
			-- upvalues: Signal2 (copy)
			Signal2(p1)
		end,
		hide = function(p1)
			-- upvalues: Signal (copy), Signal2 (copy)
			if p1 == nil or Signal(false) == p1 then
				Signal2(nil)
			end
		end,
		setActiveViewer = function(p1)
			-- upvalues: Signal2_1 (copy)
			Signal2_1(p1)
		end
	}
end
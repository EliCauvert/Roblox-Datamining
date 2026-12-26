-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local SignalsModule = require(script:FindFirstAncestor("AppChat").Parent.Signals)
local Tbl = { overlayType = nil, overlayProps = {} }

return function()
	-- upvalues: SignalsModule (copy), Tbl (copy)
	local Signal, Signal2 = SignalsModule.createSignal(table.clone(Tbl))
	local Signal1, Signal2_1 = SignalsModule.createSignal({})
	
	return {
		getCurrentOverlay = Signal,
		showOverlay = function(OverlayType, OverlayProps)
			-- upvalues: Signal2 (copy)
			Signal2({ overlayType = OverlayType, overlayProps = OverlayProps })
		end,
		dismissOverlay = function()
			-- upvalues: Signal2 (copy), Tbl (upval)
			Signal2(table.clone(Tbl))
		end,
		getOverlayDefaultProps = Signal1,
		setOverlayDefaultProps = Signal2_1
	}
end
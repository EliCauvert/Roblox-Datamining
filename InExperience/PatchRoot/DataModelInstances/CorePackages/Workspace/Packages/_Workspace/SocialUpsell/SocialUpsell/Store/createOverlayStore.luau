-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local SignalsModule = require(SocialUpsell.Parent.Signals)
local _ = require(SocialUpsell.Types)
local Tbl = { overlayType = nil, overlayProps = {} }

return function()
	-- upvalues: SignalsModule (copy), Tbl (copy)
	local Signal, Signal2 = SignalsModule.createSignal(table.clone(Tbl))
	
	return {
		getCurrentOverlay = Signal,
		setCurrentOverlay = function(OverlayType, OverlayProps)
			-- upvalues: Signal2 (copy)
			Signal2({ overlayType = OverlayType, overlayProps = OverlayProps })
		end,
		getCurrentOverlayType = SignalsModule.createComputed(function(p1)
			-- upvalues: Signal (copy)
			return Signal(p1).overlayType
		end),
		dismissCurrentOverlay = function()
			-- upvalues: Signal2 (copy), Tbl (upval)
			Signal2(table.clone(Tbl))
		end
	}
end
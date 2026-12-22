local SignalsModule = require(script:FindFirstAncestor("LayoutCore").Parent.Signals)
local PreloadThemeFontsModule = require(script.Parent.preloadThemeFonts)

local function isSameTheme(p1, p2): boolean
	return p1.name == p2.name and p1.colorMode == p2.colorMode
end

return function(Callback, p1)
	-- upvalues: SignalsModule (copy), isSameTheme (copy), PreloadThemeFontsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(Callback(false), isSameTheme)
	local v1 = nil
	
	return {
		getTheme = Signal,
		stop = SignalsModule.createEffect(function(p2)
			-- upvalues: Callback (copy), Signal (copy), v1 (ref), PreloadThemeFontsModule (upval), p1 (copy), Signal2 (copy)
			local CallbackResult = Callback(p2)
			local SignalResult = Signal(false)
			
			if CallbackResult.name == SignalResult.name and CallbackResult.colorMode == SignalResult.colorMode then
				v1 = nil
				
				return
			end
			local v2 = v1
			repeat
				if v2 ~= nil then
					local Theme = v2.theme
					
					if Theme.name == CallbackResult.name and Theme.colorMode == CallbackResult.colorMode then break end
				end
				v2 = {
					theme = CallbackResult,
					ready = PreloadThemeFontsModule(CallbackResult, p1)
				}
				v1 = v2
			until true
			if v2.ready(p2) then
				v1 = nil
				Signal2(CallbackResult)
			end
		end)
	}
end
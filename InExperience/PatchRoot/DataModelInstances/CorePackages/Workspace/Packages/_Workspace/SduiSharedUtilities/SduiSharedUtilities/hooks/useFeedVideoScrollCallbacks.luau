-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.VideoUtils)
local FFlagLuaAppSduiSuppressVideoDetectorDuringScroll = require(Parent.SharedFlags).FFlagLuaAppSduiSuppressVideoDetectorDuringScroll

return function(p1)
	-- upvalues: ReactModule (copy), FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (copy)
	return ReactModule.useCallback(function()
		-- upvalues: p1 (copy), FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (upval)
		if p1 then
			p1:onScrollStart()
			
			if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll and p1.suppressDetectorsDuringScroll then
				p1.setDetectorsUnmounted(true)
			end
		end
	end, { p1 }), (ReactModule.useCallback(function(p2)
		-- upvalues: p1 (copy), FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (upval)
		if p1 then
			if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll and p1.suppressDetectorsDuringScroll then
				p1.setDetectorsUnmounted(false)
			end
			p1:onScrollSettled("Y", p2)
		end
	end, { p1 }))
end
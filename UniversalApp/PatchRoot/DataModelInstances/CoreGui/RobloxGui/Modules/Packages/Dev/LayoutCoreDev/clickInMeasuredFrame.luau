local TelemetrySinkCheckModule = require(script:FindFirstAncestor("LayoutCoreDev").Parent.Parent.Dev.HostDev.telemetrySinkCheck)

return function(p1)
	-- upvalues: TelemetrySinkCheckModule (copy)
	return function(p2)
		-- upvalues: TelemetrySinkCheckModule (upval), p1 (copy)
		TelemetrySinkCheckModule.markInput()
		p1.click(p2)
	end
end
local TelemetrySinkCheckModule = require(script:FindFirstAncestor("LayoutCoreDev").Parent.Parent.Dev.HostDev.telemetrySinkCheck)
local WaitForLayoutModule = require(script.Parent.waitForLayout)

local function layoutRoot(p1)
	local v1 = p1
	while true do
		local Parent = v1.Parent
		if Parent == nil or (Parent == game or Parent.Parent == game) then
			break
		end
		v1 = Parent
	end
	return v1
end

return function(p2)
	-- upvalues: WaitForLayoutModule (copy), layoutRoot (copy), TelemetrySinkCheckModule (copy)
	return function(p3)
		-- upvalues: WaitForLayoutModule (upval), layoutRoot (upval), TelemetrySinkCheckModule (upval), p2 (copy)
		WaitForLayoutModule(layoutRoot(p3))
		TelemetrySinkCheckModule.markInput()
		p2.click(p3)
	end
end
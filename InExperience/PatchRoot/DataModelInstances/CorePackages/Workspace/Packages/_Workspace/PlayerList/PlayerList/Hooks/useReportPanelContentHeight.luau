-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.Parent.React)
local PanelContentHeightStoreModule = require(Parent.Common.PanelContentHeightStore)

return function(p1)
	-- upvalues: ReactModule (copy), PanelContentHeightStoreModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	
	return ReactModule.useCallback(function(Object)
		-- upvalues: UseRefResult (copy), PanelContentHeightStoreModule (upval), p1 (copy)
		if UseRefResult.current then
			UseRefResult.current:Disconnect()
			UseRefResult.current = nil
		end
		if Object == nil then return end
		local function report() --[[ Line: 37 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Object (copy), PanelContentHeightStoreModule (upval), p1 (upval)
			local UIListLayout = Object:FindFirstChildOfClass("UIListLayout")
			
			if UIListLayout then
				local Y = UIListLayout.AbsoluteContentSize.Y
				Object.CanvasSize = UDim2.new(0, 0, 0, Y)
				PanelContentHeightStoreModule.setBodyContentHeight(p1 + Y)
			end
		end
		
		local UIListLayout = Object:FindFirstChildOfClass("UIListLayout")
		
		if UIListLayout then
			UseRefResult.current = UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(report)
		end
		report()
	end, { p1 })
end
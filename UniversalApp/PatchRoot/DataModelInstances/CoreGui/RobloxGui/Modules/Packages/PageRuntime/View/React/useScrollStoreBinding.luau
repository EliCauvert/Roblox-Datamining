local TypedReactModule = require(script:FindFirstAncestor("PageRuntime").Parent.TypedReact.TypedReact)

local function bindScrollStore(p1, Object)
	p1.setScrollingFrame(Object)
	local Connections = {
		Object:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
			-- upvalues: p1 (copy), Object (copy)
			p1.setCanvasPositionFromScrollingFrame(Object)
		end),
		Object:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function()
			-- upvalues: p1 (copy), Object (copy)
			p1.setExtentsFromScrollingFrame(Object)
		end),
		Object:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
			-- upvalues: p1 (copy), Object (copy)
			p1.setExtentsFromScrollingFrame(Object)
		end)
	}
	
	return function()
		-- upvalues: Connections (copy), p1 (copy)
		for _, connection in Connections do
			connection:Disconnect()
		end
		p1.setScrollingFrame(nil)
	end
end

return {
	bindScrollStore = bindScrollStore,
	useScrollStoreBinding = function(p2, p3)
		-- upvalues: TypedReactModule (copy), bindScrollStore (copy)
		TypedReactModule.useEffect(function()
			-- upvalues: p3 (copy), bindScrollStore (upval), p2 (copy)
			return if p3 == nil then nil else bindScrollStore(p2, p3)
		end, { p2, p3 })
	end
}
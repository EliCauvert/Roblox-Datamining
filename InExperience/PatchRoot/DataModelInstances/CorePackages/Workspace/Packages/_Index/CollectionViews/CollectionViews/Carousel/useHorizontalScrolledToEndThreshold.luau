-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local ReactModule = require(script:FindFirstAncestor("CollectionViews").Parent.React)

return function(p1, p2, Callback, p3)
	-- upvalues: ReactModule (copy)
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: p3 (copy), p1 (copy), Callback (copy), p2 (copy), UseRefResult (copy)
		if not p3 then
			return nil
		end
		local Connections = {}
		
		if p1.current ~= nil and (Callback ~= nil and p2 ~= nil) then
			local Current = p1.current
			
			local function checkThreshold() --[[ Line: 32 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: Current (copy), p2 (upval), UseRefResult (upval), Callback (upval)
				local XDelta = Current.AbsoluteCanvasSize.X - Current.AbsoluteWindowSize.X - p2
				local X = Current.CanvasPosition.X
				
				if X < XDelta and UseRefResult.current then
					UseRefResult.current = false
					
					return
				end
				if XDelta < X and not UseRefResult.current then
					UseRefResult.current = true
					Callback()
				end
			end
			
			table.insert(Connections, Current:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
				-- upvalues: Current (copy), p2 (upval), UseRefResult (upval), Callback (upval)
				local XDelta = Current.AbsoluteCanvasSize.X - Current.AbsoluteWindowSize.X - p2
				local X = Current.CanvasPosition.X
				
				if X < XDelta and UseRefResult.current then
					UseRefResult.current = false
					
					return
				end
				if XDelta < X and not UseRefResult.current then
					UseRefResult.current = true
					Callback()
				end
			end))
			table.insert(Connections, Current:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function()
				-- upvalues: Current (copy), p2 (upval), UseRefResult (upval), Callback (upval)
				local XDelta = Current.AbsoluteCanvasSize.X - Current.AbsoluteWindowSize.X - p2
				local X = Current.CanvasPosition.X
				
				if X < XDelta and UseRefResult.current then
					UseRefResult.current = false
					
					return
				end
				if XDelta < X and not UseRefResult.current then
					UseRefResult.current = true
					Callback()
				end
			end))
			table.insert(Connections, Current:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
				-- upvalues: Current (copy), p2 (upval), UseRefResult (upval), Callback (upval)
				local XDelta = Current.AbsoluteCanvasSize.X - Current.AbsoluteWindowSize.X - p2
				local X = Current.CanvasPosition.X
				
				if X < XDelta and UseRefResult.current then
					UseRefResult.current = false
					
					return
				end
				if XDelta < X and not UseRefResult.current then
					UseRefResult.current = true
					Callback()
				end
			end))
			checkThreshold()
		end
		return function()
			-- upvalues: Connections (copy)
			for _, Connection in Connections do
				Connection:Disconnect()
			end
		end
	end, { p1, p3, p2, Callback })
end
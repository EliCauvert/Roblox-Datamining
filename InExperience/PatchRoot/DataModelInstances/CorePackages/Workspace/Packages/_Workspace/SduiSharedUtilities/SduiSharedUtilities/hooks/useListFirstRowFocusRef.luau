local ReactModule = require(script:FindFirstAncestor("SduiSharedUtilities").Parent.React)

local function _(Callback: (any) -> (), Current)
	if type(Callback) == "function" then
		Callback(Current)
		
		return
	end
	if Callback ~= nil then
		Callback.current = Current
	end
end

return function(Callback, HeldKey)
	-- upvalues: ReactModule (copy)
	local Current = ReactModule.useRef({}).current
	local UseMemoResult = ReactModule.useMemo(function(): boolean
		-- upvalues: Current (copy)
		return Current.mountedFrame ~= nil
	end, { Current, HeldKey })
	local UseResult = ReactModule.useCallback(function(Current1)
		-- upvalues: Current (copy), HeldKey (copy), UseMemoResult (copy), Callback (copy)
		Current.mountedFrame = Current1
		
		if Current1 == nil or Current.heldKey == HeldKey then return end
		if Current.heldFrame ~= nil and not UseMemoResult then
			Current.heldKey = HeldKey
			
			return
		end
		Current.heldFrame = Current1
		Current.heldKey = HeldKey
		
		if type(Callback) == "function" then
			Callback(Current1)
			
			return
		end
		if Callback ~= nil then
			Callback.current = Current1
		end
	end, { Current, Callback, HeldKey, UseMemoResult })
	ReactModule.useLayoutEffect(function()
		-- upvalues: Current (copy), Callback (copy)
		return function()
			-- upvalues: Current (upval), Callback (upval)
			Current.heldKey = nil
			
			if Current.heldFrame ~= nil then
				Current.heldFrame = nil
				
				if type(Callback) == "function" then
					Callback(nil)
					
					return
				end
				if Callback ~= nil then
					Callback.current = nil
				end
			end
		end
	end, { Current, Callback, HeldKey ~= nil })
	
	return if Callback == nil then nil else UseResult
end
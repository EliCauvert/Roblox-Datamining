-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ReactModule = require(script:FindFirstAncestor("GuiObjectUtils").Parent.React)

local function getRefValue(p1) --[[ Line: 10 | Recovered 3 calls inlined by the compiler ]]
	return if typeof(p1) == "table" then p1.current else p1
end

return function(p1, PropertyName)
	-- upvalues: ReactModule (copy), getRefValue (copy)
	local RefValue = getRefValue(p1)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: RefValue (copy), PropertyName (copy)
		return if RefValue then RefValue[PropertyName] else nil
	end)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), PropertyName (copy), UseStateResult2 (copy), getRefValue (upval)
		local RefValue = getRefValue(p1)
		
		if RefValue then
			UseStateResult2(RefValue[PropertyName])
		end
	end, { p1, PropertyName })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), PropertyName (copy), UseResult (copy), getRefValue (upval)
		local Connection = nil
		local RefValue = getRefValue(p1)
		
		if RefValue then
			Connection = RefValue:GetPropertyChangedSignal(PropertyName):Connect(UseResult)
			UseResult()
		end
		return function()
			-- upvalues: Connection (ref)
			if Connection then
				Connection:Disconnect()
			end
		end
	end, { RefValue, PropertyName, UseResult })
	
	return UseStateResult
end
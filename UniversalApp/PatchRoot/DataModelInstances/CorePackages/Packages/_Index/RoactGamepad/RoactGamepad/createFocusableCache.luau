-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AsFocusableModule = require(script.Parent.asFocusable)

local function checkHostProperties(p1)
	assert(Instance.new(p1):IsA("GuiObject"))
end

local function isValidFocusable(p1)
	-- upvalues: checkHostProperties (copy)
	local ValueType = typeof(p1)
	
	if ValueType == "string" then
		local Success, _ = pcall(checkHostProperties, p1)
		
		return Success
	else
		return ValueType == "function" or ValueType == "table"
	end
end

return function()
	-- upvalues: checkHostProperties (copy), AsFocusableModule (copy)
	local T = {}
	setmetatable(T, {
		__index = function(_, Key)
			-- upvalues: checkHostProperties (upval), AsFocusableModule (upval), T (copy)
			local ValueType = typeof(Key)
			local Success = nil
			
			if ValueType == "string" then
				local _
				Success, _ = pcall(checkHostProperties, Key)
			else
				Success = ValueType == "function" or ValueType == "table"
			end
			if not Success then
				error("Component " .. tostring(Key) .. " (" .. typeof(Key) .. ") is not a valid focusable component", 2)
			end
			local AsFocusableModuleResult = AsFocusableModule(Key)
			T[Key] = AsFocusableModuleResult
			
			return AsFocusableModuleResult
		end,
		__tostring = function(List): string
			local Message = "{"
			
			for i, Value in pairs(List) do
				Message = ("%s\n\t%s -> %s"):format(Message, tostring(i), (tostring(Value)))
			end
			return Message .. "\n}"
		end
	})
	
	return T
end
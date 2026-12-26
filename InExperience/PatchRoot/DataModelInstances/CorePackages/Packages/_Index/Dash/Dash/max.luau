-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local ReduceModule = require(script.Parent.reduce)

local function v1(p1, p2): boolean
	return p2 < p1
end

return function(p1, Callback1, p2)
	-- upvalues: v1 (copy), ReduceModule (copy)
	local Callback = p2 or v1
	
	if Callback1 then
		return ReduceModule(p1, function(p3, Original, p4)
			-- upvalues: Callback1 (copy), Callback (copy)
			local CallbackResult = Callback1(Original, p4)
			
			return if p3 then if Callback(CallbackResult, p3.value) then { value = CallbackResult, original = Original } else p3 else { value = CallbackResult, original = Original }
		end, nil).original
	else
		return ReduceModule(p1, function(p3, p4)
			-- upvalues: Callback (copy)
			return if p3 then if Callback(p4, p3) then p4 else p3 else p4
		end, nil)
	end
end
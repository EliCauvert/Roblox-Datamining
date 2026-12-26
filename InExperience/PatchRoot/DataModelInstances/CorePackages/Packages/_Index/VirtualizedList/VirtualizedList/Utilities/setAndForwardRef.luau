-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.Parent.Parent.React)

return function(p1)
	local GetForwardedRefFunction = p1.getForwardedRef
	local SetLocalRefFunction = p1.setLocalRef
	
	return function(Current)
		-- upvalues: GetForwardedRefFunction (copy), SetLocalRefFunction (copy)
		local ForwardedRef: (any) -> () = GetForwardedRefFunction()
		SetLocalRefFunction(Current)
		
		if typeof(ForwardedRef) == "function" then
			ForwardedRef(Current)
			
			return
		end
		if typeof(ForwardedRef) == "table" then
			ForwardedRef.current = Current
		end
	end
end
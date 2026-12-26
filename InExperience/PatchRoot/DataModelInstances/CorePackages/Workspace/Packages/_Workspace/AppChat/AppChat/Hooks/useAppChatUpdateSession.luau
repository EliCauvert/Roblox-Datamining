-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local SessionService = game:GetService("SessionService")
local ReactModule = require(script:FindFirstAncestor("AppChat").Parent.React)
local UseEffectFunction = ReactModule.useEffect
local UseRefFunction = ReactModule.useRef
local ChatSessionRefCountModule = require(script.Parent.ChatSessionRefCount)

return function(p1, p2)
	-- upvalues: SessionService (copy), UseRefFunction (copy), ChatSessionRefCountModule (copy), UseEffectFunction (copy)
	local v1 = p1 == nil or p1
	local p3 = p2 or SessionService
	local UseRefResult = UseRefFunction(false)
	
	if v1 then
		if not UseRefResult.current then
			ChatSessionRefCountModule.acquire(p3)
			UseRefResult.current = true
		end
	elseif UseRefResult.current then
		ChatSessionRefCountModule.release(p3)
		UseRefResult.current = false
	end
	UseEffectFunction(function()
		-- upvalues: UseRefResult (copy), ChatSessionRefCountModule (upval), p3 (copy)
		return function()
			-- upvalues: UseRefResult (upval), ChatSessionRefCountModule (upval), p3 (upval)
			if UseRefResult.current then
				ChatSessionRefCountModule.release(p3)
				UseRefResult.current = false
			end
		end
	end, {})
end
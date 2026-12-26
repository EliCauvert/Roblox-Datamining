-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local _ = require(script.Parent.Parent.Parent.LuauPolyfill)
local T = {}

local function replaceNil(p1) --[[ Line: 19 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: T (copy)
	return if p1 == nil then T else p1
end

local function newWeakMap() --[[ Line: 26 | Recovered 3 calls inlined by the compiler ]]
	return (setmetatable({}, { __mode = "kv" }))
end

return {
	memoize3 = function(Callback)
		-- upvalues: T (copy), replaceNil (copy), newWeakMap (copy)
		local v1 = nil
		
		return function(p1, p2, p3)
			-- upvalues: T (upval), v1 (ref), Callback (copy), replaceNil (upval), newWeakMap (upval)
			local ReplaceNilResult = replaceNil(p1)
			local ReplaceNilResult1 = replaceNil(p2)
			local ReplaceNilResult2 = replaceNil(p3)
			
			if not v1 then
				v1 = newWeakMap()
			end
			local v2 = v1[ReplaceNilResult]
			local v3 = nil
			
			if v2 then
				v3 = v2[ReplaceNilResult1]
				
				if v3 then
					local v4 = v3[ReplaceNilResult2]
					
					if v4 ~= nil then
						return if v4 == T then nil else v4
					end
				end
			else
				v2 = newWeakMap()
				v1[ReplaceNilResult] = v2
			end
			if not v3 then
				v3 = newWeakMap()
				v2[ReplaceNilResult1] = v3
			end
			local CallbackResult = Callback(p1, p2, p3)
			v3[ReplaceNilResult2] = replaceNil(CallbackResult)
			
			return CallbackResult
		end
	end
}
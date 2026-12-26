-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Module = {}
local LuauPolyfillModule = require(script.Parent.Parent.Parent.Parent.LuauPolyfill)
local Object = LuauPolyfillModule.Object
local Set = LuauPolyfillModule.Set
local Array = LuauPolyfillModule.Array
require(script.Parent.Parent.globals)
local IsNonNullObjectFunction = require(script.Parent.objects).isNonNullObject

local function deepFreeze(p1)
	-- upvalues: Set (copy), IsNonNullObjectFunction (copy), Object (copy), Array (copy)
	local NewSet = Set.new({ p1 })
	
	for _, Value in NewSet do
		if IsNonNullObjectFunction(Value) then
			if not table.isfrozen(Value) then
				Object.freeze(Value)
			end
			Array.forEach(Object.keys(Value), function(p2)
				-- upvalues: IsNonNullObjectFunction (upval), Value (copy), NewSet (copy)
				if IsNonNullObjectFunction(Value[p2]) then
					NewSet:add(Value[p2])
				end
			end)
		end
	end
	return p1
end

function Module.maybeDeepFreeze(p2)
	-- upvalues: deepFreeze (copy)
	if _G.__DEV__ then
		deepFreeze(p2)
	end
	return p2
end

return Module
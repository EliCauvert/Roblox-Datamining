-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local IsSymbolFunction = require(Parent.Utils.jsHelpers).isSymbol
local Callback = nil

local function mergeDeep(Entry, p1)
	-- upvalues: Boolean (copy), Callback (ref), IsSymbolFunction (copy), Array (copy), Object (copy), mergeDeep (copy)
	local p2 = p1 ~= nil and p1
	local Entry1 = if Boolean.toJSBoolean(Entry[1]) then Entry[1] else {}
	local T = {}
	
	for _, Value in Entry do
		local ToJSBooleanFunction = Boolean.toJSBoolean
		local CallbackResult = Callback(Entry1)
		
		if ToJSBooleanFunction(if Boolean.toJSBoolean(CallbackResult) then Callback(Value) else CallbackResult) then
			for i in Value do
				if not IsSymbolFunction(i) then
					if not Boolean.toJSBoolean(Callback(Value[tostring(i)])) then
						Object.assign(T, { [tostring(i)] = Value[tostring(i)] })
					elseif Array.indexOf(Object.keys(T), (tostring(i))) == -1 then
						Object.assign(T, { [tostring(i)] = Value[tostring(i)] })
					else
						T[i] = mergeDeep({ T[i], Value[i] }, p2)
					end
				end
			end
		end
	end
	return T
end

Callback = function(p3): boolean
	-- upvalues: Boolean (copy), Array (copy)
	return Boolean.toJSBoolean(p3) and (typeof(p3) == "table" and not (Array.isArray(p3) and #p3 > 0))
end

return { mergeDeep = mergeDeep }
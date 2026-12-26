-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local InspectFunction = require(script.Parent.Parent.Parent.LuauPolyfill).util.inspect
local ArrayContainsModule = require(script.Parent.Parent.luaUtils.arrayContains)

return function(p1, List, p2)
	-- upvalues: ArrayContainsModule (copy), InspectFunction (copy)
	if #p1 ~= #List then
		return {
			pass = false,
			message = ("Received array length %s / expected length %s"):format(tostring(#p1), (tostring(#List)))
		}
	end
	for _, Value in ipairs(List) do
		if not ArrayContainsModule(p1, Value, p2) then
			return {
				pass = false,
				message = ("Expected item %s to be in Array %s"):format(InspectFunction(Value), InspectFunction(p1))
			}
		end
	end
	return { pass = true, message = "" }
end
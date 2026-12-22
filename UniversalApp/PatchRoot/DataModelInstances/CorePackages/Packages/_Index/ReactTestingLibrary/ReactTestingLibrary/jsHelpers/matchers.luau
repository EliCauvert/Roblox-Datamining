local Array = require(script.Parent.Parent.Parent.LuauPolyfill).Array

return {
	toMatchInlineSnapshot = function(_, p1, p2)
		-- upvalues: Array (copy)
		local function serialize(p3)
			-- upvalues: Array (upval), serialize (copy)
			if typeof(p3) == "string" then
				return p3
			elseif Array.isArray(p3) then
				return (("Array [\n%s\n]"):format(Array.join(Array.map(p3, function(p4)
					-- upvalues: serialize (upval)
					return serialize(p4)
				end), ",")))
			else
				error("toMatchInlineSnapshot does not support " .. typeof(p3) .. ", please implement it yourself")
			end
		end
		
		local function _(p3, p4): boolean
			-- upvalues: serialize (copy)
			return serialize(p3) == p4
		end
		
		return {
			pass = serialize(p1) == p2,
			message = function(): string
				-- upvalues: p2 (copy), serialize (copy), p1 (copy)
				return "expected " .. p2 .. " to equal " .. serialize(p1)
			end
		}
	end
}
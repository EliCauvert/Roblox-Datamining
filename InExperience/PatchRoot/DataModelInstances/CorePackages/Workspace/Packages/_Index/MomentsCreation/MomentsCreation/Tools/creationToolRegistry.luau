-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local _ = require(script:FindFirstAncestor("MomentsCreation").Types.CreationFlowTypes)

return function(p1)
	local T = {}
	local List = {}
	
	local function rebuildOrdered()
		-- upvalues: List (ref), T (copy)
		List = {}
		
		for _, Value in T do
			table.insert(List, Value)
		end
		table.sort(List, function(A, B): boolean
			return (A.cta.order or 0) < (B.cta.order or 0)
		end)
	end
	
	local function register(List) --[[ Line: 29 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T (copy), rebuildOrdered (copy)
		for _, Value in List do
			T[Value.kind] = Value
		end
		rebuildOrdered()
	end
	
	local function get(p2)
		-- upvalues: T (copy)
		return T[p2]
	end
	
	local function getAll()
		-- upvalues: List (ref)
		return List
	end
	
	if p1 ~= nil then
		register(p1)
	end
	return { register = register, get = get, getAll = getAll }
end
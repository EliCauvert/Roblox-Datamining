-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local _ = require(script:FindFirstAncestor("MomentsCommon").Media.MediaTypes)

return function()
	local T = {}
	
	return {
		register = function(p1)
			-- upvalues: T (copy)
			assert(not T[p1.kind], `mediaNodeRegistry: kind "{p0.kind}" already registered`)
			T[p1.kind] = p1
		end,
		getFactory = function(p1)
			-- upvalues: T (copy)
			return T[p1]
		end,
		create = function(p1, p2, p3)
			-- upvalues: T (copy)
			local Entry = T[p1]
			assert(Entry, `mediaNodeRegistry: no factory registered for kind "{p2}"`)
			
			return Entry.create(p2, p3)
		end,
		getKinds = function()
			-- upvalues: T (copy)
			local List = {}
			
			for i in T do
				table.insert(List, i)
			end
			table.sort(List)
			
			return List
		end
	}
end
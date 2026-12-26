-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script:FindFirstAncestor("ViewRecycler").Core.Types)
local KeyUtilsModule = require(script.Parent.KeyUtils)

local function v2() end

return function(Tbl, p1)
	-- upvalues: KeyUtilsModule (copy), v2 (copy)
	local Copy = table.clone(Tbl)
	local KeysForResult = KeyUtilsModule.keysFor(Copy, p1)
	
	return {
		getItemCount = function(): number
			-- upvalues: Copy (copy)
			return #Copy
		end,
		getItem = function(p2)
			-- upvalues: Copy (copy)
			return Copy[p2]
		end,
		getItemKey = function(p2)
			-- upvalues: KeysForResult (copy)
			return KeysForResult[p2]
		end,
		getItems = function(p2, p3)
			-- upvalues: Copy (copy)
			return table.move(Copy, p2, p3, 1, {})
		end,
		subscribe = function(_)
			-- upvalues: v2 (upval)
			return v2
		end
	}
end
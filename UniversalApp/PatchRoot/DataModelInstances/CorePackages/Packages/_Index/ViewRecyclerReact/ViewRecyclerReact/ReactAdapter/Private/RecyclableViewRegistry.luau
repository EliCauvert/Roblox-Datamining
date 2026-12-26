-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local _ = require(ViewRecyclerReact.Parent.React)
local _ = require(ViewRecyclerReact.ReactAdapter.RecyclableViewReadiness)
local _ = require(ViewRecyclerReact.Parent.Signals)
local Meta = setmetatable({}, { __mode = "k" })

return {
	register = function(Key, p1)
		-- upvalues: Meta (copy)
		Meta[Key] = p1
	end,
	isRegistered = function(p1): boolean
		-- upvalues: Meta (copy)
		return Meta[p1] ~= nil
	end,
	getMetadata = function(p1)
		-- upvalues: Meta (copy)
		return Meta[p1]
	end
}
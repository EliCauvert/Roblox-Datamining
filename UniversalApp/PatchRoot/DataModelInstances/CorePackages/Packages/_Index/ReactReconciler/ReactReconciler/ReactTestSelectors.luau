-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Parent.LuauPolyfill)
local SupportsTestSelectors = require(script.Parent.ReactFiberHostConfig).supportsTestSelectors
local T = {}

return {
	onCommitRoot = function()
		-- upvalues: SupportsTestSelectors (copy), T (copy)
		if SupportsTestSelectors then
			for _, Value in T do
				Value()
			end
		end
	end
}
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Parent.Parent.LuauPolyfill)

local function v1(...)
	error("Not implemented. Dependencies used upstream aren't implemented")
end

return {
	default = function(p1)
		-- upvalues: v1 (copy)
		local T = {}
		
		for _, SupportedCommand in ipairs(p1.supportedCommands) do
			T[SupportedCommand] = function(p2, ...)
				-- upvalues: v1 (upval), SupportedCommand (copy)
				v1(p2, SupportedCommand, ...)
			end
		end
		return T
	end
}
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SymbolsModule = require(script.Parent.symbols)

local function resetMock(p1, p2)
	-- upvalues: SymbolsModule (copy), resetMock (copy)
	local Meta = getmetatable(p1)
	Meta[SymbolsModule.Calls] = {}
	
	for _, Value in pairs(Meta[SymbolsModule.Children]) do
		if not p2[Value] then
			p2[Value] = true
			resetMock(Value, p2)
		end
	end
end

return function(p3)
	-- upvalues: resetMock (copy)
	resetMock(p3, {})
end
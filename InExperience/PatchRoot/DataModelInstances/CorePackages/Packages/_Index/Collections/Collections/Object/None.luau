-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Proxy = newproxy(true)

getmetatable(Proxy).__tostring = function(): string
	return "Object.None"
end

return Proxy
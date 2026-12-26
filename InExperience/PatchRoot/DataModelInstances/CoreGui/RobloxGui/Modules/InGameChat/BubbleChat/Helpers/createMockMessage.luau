-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CryoModule = require(game:GetService("CorePackages").Packages.Cryo)
local Timestamp = 0

return function(p1)
	-- upvalues: Timestamp (ref), CryoModule (copy)
	Timestamp += 1
	
	return CryoModule.Dictionary.join({
		name = "Foo",
		userId = "1",
		text = "Hello, World!",
		id = tostring(Timestamp),
		timestamp = Timestamp
	}, p1)
end
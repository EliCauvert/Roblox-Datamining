-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local CommandsModule = require(script.Parent.Commands)

return function(Text: string, p1)
	-- upvalues: CommandsModule (copy)
	for _, Value in CommandsModule do
		for _, Alias in Value.aliases do
			if Text == Alias or string.find(Text, "^" .. Alias .. "%s") ~= nil then
				return Value.run(Text, p1)
			end
		end
	end
	return nil
end
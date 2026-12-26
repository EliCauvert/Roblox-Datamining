-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local NewResult = require(script.Parent.pageLogger):new()
NewResult:setContext({ bar = "bar" })

return function(): string
	-- upvalues: NewResult (copy)
	NewResult:info("calling {root} {foo} {bar}")
	
	return "done"
end
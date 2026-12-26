-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local LoggerModule = require(Foundation.Utility.Logger)

return (require(Parent.React).createContext(function(): string
	-- upvalues: LoggerModule (copy)
	LoggerModule:warning("No Style Provider found")
	
	return ""
end))
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Module = {}
local LuauPolyfillModule = require(script.Parent.Parent.Parent.Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local NewResult = LuauPolyfillModule.Map.new(nil)
local List = {
	"0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "a", "b", "c", "d", "e", "f",
	"g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v",
	"w", "x", "y", "z"
}
math.randomseed(os.clock())

local function uuid(): string
	-- upvalues: List (copy)
	local Text = ""
	
	for _ = 1, 11 do
		Text ..= List[math.random(1, 36)]
	end
	return Text
end

Module.uuid = uuid

function Module.makeUniqueId(p1): string
	-- upvalues: uuid (copy), Boolean (copy), NewResult (copy)
	local UuidResult = uuid()
	local GetResult = Boolean.toJSBoolean(NewResult:get(p1)) and NewResult:get(p1) or 1
	NewResult:set(p1, GetResult + 1)
	
	return ("%s:%s:%s"):format(p1, tostring(GetResult), UuidResult)
end

return Module
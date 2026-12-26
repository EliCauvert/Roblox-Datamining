-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local _ = require(script.Parent.IdentityRoleTypes)
local Repeated = string.rep("A", 40)
local List = {
	{ displayText = "VIP", color = Color3.fromHex("0D69AC") },
	{
		displayText = "CCCCCCCCCCCCCCCC",
		color = Color3.fromHex("4B974B")
	},
	{
		displayText = "Shadow Ninja yolos",
		color = Color3.fromHex("393B3D")
	},
	{
		displayText = "<b>Boss</b> & \"Co\"",
		color = Color3.fromHex("F5CD30")
	},
	{
		displayText = string.rep("W", 48),
		color = Color3.fromHex("C4281C")
	},
	{
		displayText = "管理员",
		color = Color3.fromHex("6E3CBE")
	},
	{
		displayText = "مشرف",
		color = Color3.fromHex("00A2FF")
	},
	{
		displayText = "🔥 On Fire 🔥",
		color = Color3.fromHex("FF8800")
	},
	{ displayText = "X", color = Color3.fromHex("FFFFFF") },
	{ displayText = "Night", color = Color3.fromHex("000000") },
	{
		displayText = "  padded  ",
		color = Color3.fromHex("808080")
	},
	{
		displayText = "Tab\tNew\nLine",
		color = Color3.fromHex("393B3D")
	},
	{
		displayText = "Модератор Р",
		color = Color3.fromHex("393B3D")
	}
}
local List1 = {
	{
		displayText = "Ultimate Monsters",
		color = Color3.fromHex("393B3D")
	},
	{
		displayText = "Shadow Ninja yolos",
		color = Color3.fromHex("393B3D")
	}
}

local function withName(Text: string, Repeated): string --[[ Line: 44 | Recovered 1 call inlined by the compiler ]]
	local Match: string? = string.match(Text, "^(<font[^>]*>)")
	
	return if Match then `{Match}{Repeated}:</font>` else `{Repeated}:`
end

return {
	LONG_NAME = Repeated,
	formatPrefix = function(Str: string): string
		-- upvalues: Repeated (copy), withName (copy)
		return withName(Str, Repeated)
	end,
	getRoles = function()
		-- upvalues: List (copy)
		return List
	end,
	getReferenceRoles = function()
		-- upvalues: List1 (copy)
		return List1
	end
}
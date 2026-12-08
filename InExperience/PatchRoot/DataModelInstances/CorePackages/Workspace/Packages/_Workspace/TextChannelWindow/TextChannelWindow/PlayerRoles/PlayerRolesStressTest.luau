local _ = require(script.Parent.IdentityRoleTypes)
local Repeated = string.rep("A", 40)
local list = {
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
local list1 = {
	{
		displayText = "Ultimate Monsters",
		color = Color3.fromHex("393B3D")
	},
	{
		displayText = "Shadow Ninja yolos",
		color = Color3.fromHex("393B3D")
	}
}

local function _(Text: string, p1): string
	local Match: string? = string.match(Text, "^(<font[^>]*>)")
	
	return if Match then `{Match}{p1}:</font>` else `{p1}:`
end

return {
	LONG_NAME = Repeated,
	formatPrefix = function(Text: string): string
		-- upvalues: Repeated (copy)
		local Match: string? = string.match(Text, "^(<font[^>]*>)")
		
		return if Match then `{Match}{Repeated}:</font>` else `{Repeated}:`
	end,
	getRoles = function()
		-- upvalues: list (copy)
		return list
	end,
	getReferenceRoles = function()
		-- upvalues: list1 (copy)
		return list1
	end
}
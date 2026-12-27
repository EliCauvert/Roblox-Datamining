local _ = require(script.Parent.IdentityRoleTypes)
local list = {
	{
		{ displayText = "Staff", color = Color3.fromHex("F5CD30") },
		{
			displayText = "Fireman",
			color = Color3.fromHex("C4281C")
		}
	},
	{
		{ displayText = "VIP", color = Color3.fromHex("0D69AC") }
	},
	{
		{
			displayText = "Ultimate Monsters",
			color = Color3.fromHex("393B3D")
		},
		{
			displayText = "Shadow Ninja yolos",
			color = Color3.fromHex("393B3D")
		}
	},
	{
		{ displayText = "VIP", color = Color3.fromHex("0D69AC") },
		{
			displayText = "CCCCCCCCCCCCCCCC",
			color = Color3.fromHex("4B974B")
		}
	}
}

return function(p1)
	-- upvalues: list (copy)
	local TextSource = p1.TextSource
	
	return if TextSource == nil then {} else list[TextSource.UserId % #list + 1]
end
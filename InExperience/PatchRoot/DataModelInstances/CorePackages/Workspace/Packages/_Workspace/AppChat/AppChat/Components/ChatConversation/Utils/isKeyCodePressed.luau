-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ArgCheckModule = require(script:FindFirstAncestor("AppChat").Parent.ArgCheck)

return function(Inputs, ...): boolean
	-- upvalues: ArgCheckModule (copy)
	ArgCheckModule.isType(Inputs, "table", "isKeyCodePressed.pressedKeys")
	local KeyCodes = { ... }
	
	for _, Input in ipairs(Inputs) do
		for _, KeyCode in ipairs(KeyCodes) do
			if Input.KeyCode == KeyCode then
				return true
			end
		end
	end
	return false
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Enabled = false

return {
	setEnabled = function(Value)
		-- upvalues: Enabled (ref)
		Enabled = Value
	end,
	isEnabled = function()
		-- upvalues: Enabled (ref)
		return Enabled
	end,
	log = function(p1, p2)
		-- upvalues: Enabled (ref)
		if not Enabled then return end
		if p2 then
			print(`[ChatTextArea] {p1} | {p2}`)
		else
			print(`[ChatTextArea] {p1}`)
		end
	end
}
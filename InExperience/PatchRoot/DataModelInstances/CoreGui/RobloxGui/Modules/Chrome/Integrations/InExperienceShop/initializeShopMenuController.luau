-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(GuiService, p1)
	p1:connect(function(Open)
		-- upvalues: GuiService (copy)
		GuiService:SetMenuIsOpen(Open, "in_experience_shop")
	end)
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local GuiService = game:GetService("GuiService")

return function(): number
	-- upvalues: GuiService (copy)
	local Success, Result = pcall(function()
		-- upvalues: GuiService (upval)
		local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
		
		return GuiService:GetInsetArea(Enum.ScreenInsets.None).Max.Y - InsetArea.Max.Y
	end)
	
	if Success and typeof(Result) == "number" then
		return (math.max(0, Result))
	else
		local Success1, _, Result3 = pcall(function()
			-- upvalues: GuiService (upval)
			return GuiService:GetGuiInset()
		end)
		
		return if Success1 and typeof(Result3) == "Vector2" then math.max(0, Result3.Y) else 0
	end
end
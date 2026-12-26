-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Frame)
	local Success, Result = pcall(function()
		-- upvalues: Frame (copy)
		return Frame:GetStyled("BackgroundTransparency")
	end)
	
	return if Success and type(Result) == "number" then Result else Frame.BackgroundTransparency
end
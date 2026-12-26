-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SSUIMetaLuaEngineFeature = game:GetEngineFeature("SSUIMetaLua")

return function(p1)
	-- upvalues: SSUIMetaLuaEngineFeature (copy)
	if SSUIMetaLuaEngineFeature then
		pcall(function()
			-- upvalues: p1 (copy)
			local SafetyService = game:GetService("SafetyService")
			
			if p1 then
				SafetyService:ReportChatSuspensionDialogOpen()
			else
				SafetyService:ReportChatSuspensionDialogClose()
			end
		end)
	end
end
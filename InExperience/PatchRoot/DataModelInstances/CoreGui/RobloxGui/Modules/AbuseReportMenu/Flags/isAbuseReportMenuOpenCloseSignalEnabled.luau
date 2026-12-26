-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

game:DefineFastFlag("AbuseReportMenuOpenCloseSignal", false)

return function()
	if game:GetEngineFeature("AbuseReportMenuOpenCloseSignal") then
		return game:GetFastFlag("AbuseReportMenuOpenCloseSignal")
	else
		return false
	end
end
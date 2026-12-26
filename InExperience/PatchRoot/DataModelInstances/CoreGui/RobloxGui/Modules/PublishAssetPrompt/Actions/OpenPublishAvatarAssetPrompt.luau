-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return require(game:GetService("CorePackages").Packages.Rodux).makeActionCreator(script.Name, function(PromptType, AccessoryType, Guid, Scopes)
	return {
		promptInfo = {
			promptType = PromptType,
			accessoryType = AccessoryType,
			guid = Guid,
			scopes = Scopes
		}
	}
end)
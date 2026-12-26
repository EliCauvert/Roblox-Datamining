-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AuthLocalStorageKeysModule = require(script:FindFirstAncestor("AuthCommon").Enums.AuthLocalStorageKeys)
local AppStorageService = game:GetService("AppStorageService")

return function(): boolean
	-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
	return AppStorageService:GetItem(AuthLocalStorageKeysModule.IosAuthServiceEnabled) == "true"
end
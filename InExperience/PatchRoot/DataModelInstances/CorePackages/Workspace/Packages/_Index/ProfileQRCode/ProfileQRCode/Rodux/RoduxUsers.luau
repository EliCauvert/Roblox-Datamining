-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")

return require(ProfileQRCode.Parent.LuaSocialLibrariesDeps).RoduxUsers.config({
	keyPath = require(ProfileQRCode.Common.Constants).RODUX_KEY .. ".Users"
})
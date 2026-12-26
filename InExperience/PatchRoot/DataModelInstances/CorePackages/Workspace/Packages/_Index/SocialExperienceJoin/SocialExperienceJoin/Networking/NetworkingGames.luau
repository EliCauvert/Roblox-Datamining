-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local SocialExperienceJoin = script:FindFirstAncestor("SocialExperienceJoin")

return (require(SocialExperienceJoin.Parent.LuaSocialLibrariesDeps).NetworkingGames.config({
	roduxNetworking = require(SocialExperienceJoin.Networking.myRoduxNetworking)
}))
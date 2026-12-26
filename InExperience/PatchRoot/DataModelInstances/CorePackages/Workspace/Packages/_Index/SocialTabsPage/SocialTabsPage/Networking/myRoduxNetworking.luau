-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")

return require(SocialTabsPage.Parent.RoduxNetworking).config({
	keyPath = require(SocialTabsPage.Common.Constants).RODUX_KEY .. ".NetworkStatus",
	networkImpl = require(SocialTabsPage.Networking.networkImpl)
})
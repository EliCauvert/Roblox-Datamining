-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UserSearch = script:FindFirstAncestor("UserSearch")
local LuaSocialLibrariesDepsModule = require(UserSearch.Parent.LuaSocialLibrariesDeps)
local MyRoduxNetworkingModule = require(UserSearch.Networking.myRoduxNetworking)

return if require(UserSearch.Flags.FFlagUserSearchPresenceStoreMigration) then nil else LuaSocialLibrariesDepsModule.NetworkingPresence.config({ roduxNetworking = MyRoduxNetworkingModule })
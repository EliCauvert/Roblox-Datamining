-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

return require(AvatarWorkshop.Parent.Signals).createComputed((require(AvatarWorkshop.Stores.Creators.createAvatarStateStore)))
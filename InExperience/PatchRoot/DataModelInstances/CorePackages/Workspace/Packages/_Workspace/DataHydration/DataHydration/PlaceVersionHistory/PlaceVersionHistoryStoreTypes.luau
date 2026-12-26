-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local _ = require(DataHydration.DataHydrationTypes)
local _ = require(Parent.Signals)

return {
	SaveType = { Null = 0, AutoSave = 1, ManualSave = 2 },
	PublishStatus = { NotPublished = 0, Live = 1, PreviouslyPublished = 2 }
}
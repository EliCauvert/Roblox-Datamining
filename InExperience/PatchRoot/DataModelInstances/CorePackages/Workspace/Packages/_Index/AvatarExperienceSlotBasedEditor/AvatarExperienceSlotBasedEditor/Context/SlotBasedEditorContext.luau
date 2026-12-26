-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local _ = require(script.Parent.Parent.Enums.Categories)
local _ = require(script.Parent.Parent.Enums.ScreenLayout)
local _ = require(script.Parent.Parent.Enums.ItemView)
local _ = require(script.Parent.Parent.Stores.createCategoryInventoryStore)
local _ = require(script.Parent.Parent.Stores.createSortAndFiltersStore)
local _ = require(script.Parent.Parent.Stores.createSlotBasedEditorStore)
local _ = require(script.Parent.Parent.Stores.createThumbnailLatencyStore)
local ReactModule = require(Parent.React)
local _ = require(script.Parent.Parent.Types)

return (ReactModule.createContext(nil))
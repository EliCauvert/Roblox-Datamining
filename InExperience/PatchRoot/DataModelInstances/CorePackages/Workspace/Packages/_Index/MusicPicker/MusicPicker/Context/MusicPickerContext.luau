-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local MusicPicker = script:FindFirstAncestor("MusicPicker")
local ReactModule = require(MusicPicker.Parent.React)
local _ = require(MusicPicker.Types.MusicPickerTypes)

return (ReactModule.createContext({
	previewingId = nil,
	togglePreview = function() end,
	savedIds = {},
	toggleSaved = function() end
}))
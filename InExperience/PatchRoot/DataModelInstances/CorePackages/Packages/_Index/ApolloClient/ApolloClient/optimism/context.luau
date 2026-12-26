-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent
local _ = require(script.Parent.anyEntryTypes)
local NewResult = require(Parent.wry.context).Slot.new()
local ContextModule = require(Parent.wry.context)

return {
	parentEntrySlot = NewResult,
	bindContext = ContextModule.bind,
	noContext = ContextModule.noContext,
	setTimeout = ContextModule.setTimeout
}
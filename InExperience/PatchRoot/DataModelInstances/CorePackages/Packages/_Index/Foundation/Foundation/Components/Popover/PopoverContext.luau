-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local LoggerModule = require(Foundation.Utility.Logger)
local ReactModule = require(Parent.React)
local _ = require(Foundation.Utility.Plugin.StudioUri)
local _ = require(Foundation.Components.Types)

return ReactModule.createContext({
	anchor = nil,
	anchorUri = nil,
	isOpen = false,
	testId = "",
	setAnchor = function(_)
		-- upvalues: LoggerModule (copy)
		LoggerModule:warning("No PopoverProvider found for Popover")
	end,
	setAnchorUri = function(_)
		-- upvalues: LoggerModule (copy)
		LoggerModule:warning("No PopoverProvider found for Popover")
	end
})
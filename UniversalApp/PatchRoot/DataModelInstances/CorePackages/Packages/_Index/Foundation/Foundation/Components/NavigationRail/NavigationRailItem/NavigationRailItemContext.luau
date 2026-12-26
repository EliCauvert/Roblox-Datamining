-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Types)

return ReactModule.createContext({
	backgroundStyle = nil,
	collapseProgress = nil,
	heldWidth = nil,
	isResizing = nil,
	isTargetCollapsed = nil,
	railWidth = nil
})
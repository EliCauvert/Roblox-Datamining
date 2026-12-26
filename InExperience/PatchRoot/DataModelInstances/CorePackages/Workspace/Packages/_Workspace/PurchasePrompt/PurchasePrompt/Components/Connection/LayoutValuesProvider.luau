-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Roact = require(PurchasePrompt.Parent.PurchasePromptDeps).Roact
local LayoutValuesModule = require(PurchasePrompt.Services.LayoutValues)
local LayoutValuesContextModule = require(script.Parent.LayoutValuesContext)

return function(p1)
	-- upvalues: LayoutValuesModule (copy), Roact (copy), LayoutValuesContextModule (copy)
	return Roact.createElement(LayoutValuesContextModule.Provider, {
		value = LayoutValuesModule.new(p1.isTenFootInterface).layout
	}, Roact.oneChild(p1[Roact.Children]))
end
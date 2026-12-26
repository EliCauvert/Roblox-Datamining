-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Roact = require(script:FindFirstAncestor("PurchasePrompt").Parent.PurchasePromptDeps).Roact
local LayoutValuesContextModule = require(script.Parent.LayoutValuesContext)

return function(Callback)
	-- upvalues: Roact (copy), LayoutValuesContextModule (copy)
	assert(type(Callback) == "function", "Expect withLayoutValues callback to be a function.")
	
	return Roact.createElement(LayoutValuesContextModule.Consumer, { render = Callback })
end
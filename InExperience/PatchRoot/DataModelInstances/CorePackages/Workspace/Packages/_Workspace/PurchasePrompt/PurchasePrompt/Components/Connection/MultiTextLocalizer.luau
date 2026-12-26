-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local PurchasePromptDepsModule = require(script:FindFirstAncestor("PurchasePrompt").Parent.PurchasePromptDeps)
local Roact = PurchasePromptDepsModule.Roact
local T = PurchasePromptDepsModule.t
local LocalizationContextConsumerModule = require(script.Parent.LocalizationContextConsumer)
local StrictInterfaceResult = T.strictInterface({ locKeys = T.table, render = T.callback })
local StrictInterfaceResult1 = T.strictInterface({ key = T.string, params = T.optional(T.table) })

return function(p1)
	-- upvalues: StrictInterfaceResult (copy), StrictInterfaceResult1 (copy), Roact (copy), LocalizationContextConsumerModule (copy)
	assert(StrictInterfaceResult(p1))
	
	for _, LocKey in pairs(p1.locKeys) do
		assert(StrictInterfaceResult1(LocKey))
	end
	local RenderFunction = p1.render
	
	return Roact.createElement(LocalizationContextConsumerModule, {
		render = function(p2)
			-- upvalues: p1 (copy), RenderFunction (copy)
			local FormatResults = {}
			
			for i, LocKey in pairs(p1.locKeys) do
				FormatResults[i] = p2:Format(LocKey.key, LocKey.params)
			end
			return RenderFunction(FormatResults)
		end
	})
end
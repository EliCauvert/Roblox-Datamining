-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent.Parent.Parent
local RoactModule = require(Parent.Roact)
local TModule = require(Parent.t)
local LocaleRoactContextModule = require(script.Parent.LocaleRoactContext)
local StrictInterfaceResult = TModule.strictInterface({ keys = TModule.table, render = TModule.callback })
local StrictInterfaceResult1 = TModule.strictInterface({
	key = TModule.string,
	params = TModule.optional(TModule.table)
})

return function(p1)
	-- upvalues: StrictInterfaceResult (copy), StrictInterfaceResult1 (copy), RoactModule (copy), LocaleRoactContextModule (copy)
	assert(StrictInterfaceResult(p1))
	
	for _, Key in pairs(p1.keys) do
		assert(StrictInterfaceResult1(Key))
	end
	local RenderFunction = p1.render
	
	return RoactModule.createElement(LocaleRoactContextModule.Consumer, {
		render = function(p2)
			-- upvalues: p1 (copy), RenderFunction (copy)
			local FormatResults = {}
			
			for i, Key in pairs(p1.keys) do
				FormatResults[i] = p2:Format(Key.key, Key.params)
			end
			return RenderFunction(FormatResults)
		end
	})
end
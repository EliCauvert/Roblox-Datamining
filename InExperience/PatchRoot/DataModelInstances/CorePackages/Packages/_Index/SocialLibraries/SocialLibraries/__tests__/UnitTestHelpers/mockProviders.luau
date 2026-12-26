-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local RoactRoduxModule = require(script:FindFirstAncestor("Packages").Dev.RoactRodux)
local DependenciesModule = require(script.Parent.Parent.Parent.dependencies)
local Roact = DependenciesModule.Roact
local Rodux = DependenciesModule.Rodux
local MockStyleModule = require(script.Parent.mockStyle)
local MockNavigationModule = require(script.Parent.mockNavigation)
local NewResult = Rodux.Store.new(function()
	return {}
end, {}, { Rodux.thunkMiddleware })

return function(p1, p2)
	-- upvalues: NewResult (copy), MockNavigationModule (copy), MockStyleModule (copy), Roact (copy), RoactRoduxModule (copy)
	local p3 = p2 or {}
	
	return Roact.createElement(RoactRoduxModule.StoreProvider, { store = p3.store or NewResult }, {
		children = MockStyleModule((p3.mockNavigation or MockNavigationModule)(p1))
	})
end
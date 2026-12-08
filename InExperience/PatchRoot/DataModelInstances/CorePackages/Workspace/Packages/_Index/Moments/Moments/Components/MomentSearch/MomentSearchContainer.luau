local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local MomentSearchViewModule = require(script.Parent.MomentSearchView)
local UseMomentSearchViewModelModule = require(script.Parent.useMomentSearchViewModel)
local FFlagMomentsSearchInterfaceModule = require(Moments.Flags.FFlagMomentsSearchInterface)

return function(p1)
	-- upvalues: UseMomentSearchViewModelModule (copy), ReactModule (copy), MomentSearchViewModule (copy), FFlagMomentsSearchInterfaceModule (copy), FoundationModule (copy)
	local Element = ReactModule.createElement(MomentSearchViewModule, (UseMomentSearchViewModelModule(p1)))
	
	return if FFlagMomentsSearchInterfaceModule then ReactModule.createElement(FoundationModule.View, { tag = "size-full" }, { Search = Element }) else ReactModule.createElement(FoundationModule.View, { tag = "size-full" }, {
		Theme = ReactModule.createElement(FoundationModule.FoundationProvider, { colorMode = FoundationModule.Enums.ColorMode.Dark }, { Search = Element })
	})
end
local TypedReactModule = require(script:FindFirstAncestor("SduiPage").Parent.TypedReact.TypedReact)
local SduiPageLazyModule = require(script.Parent.SduiPageLazy)

return (table.freeze({
	routeView = function(Definition, Page)
		-- upvalues: TypedReactModule (copy), SduiPageLazyModule (copy)
		return TypedReactModule.memo(function(p1)
			-- upvalues: TypedReactModule (upval), SduiPageLazyModule (upval), Definition (copy), Page (copy)
			return TypedReactModule.createElement(SduiPageLazyModule, { definition = Definition, page = Page, entry = p1.entry })
		end)
	end
}))
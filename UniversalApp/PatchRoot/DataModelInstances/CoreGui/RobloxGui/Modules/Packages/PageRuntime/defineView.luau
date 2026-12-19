local ComponentReactModule = require(script.Parent.componentReact)

return function(p1)
	-- upvalues: ComponentReactModule (copy)
	return table.freeze({ react = ComponentReactModule(p1.view) })
end
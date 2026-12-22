local PromiseModule = require(script.Parent.Parent.Promise)

return {
	default = function(p1)
		-- upvalues: PromiseModule (copy)
		return PromiseModule.is(p1)
	end
}
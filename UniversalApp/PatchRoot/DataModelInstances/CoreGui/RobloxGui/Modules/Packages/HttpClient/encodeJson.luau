local CodecsModule = require(script.Parent.codecs)

return function(p1)
	-- upvalues: CodecsModule (copy)
	return (CodecsModule.encodeJson(p1))
end
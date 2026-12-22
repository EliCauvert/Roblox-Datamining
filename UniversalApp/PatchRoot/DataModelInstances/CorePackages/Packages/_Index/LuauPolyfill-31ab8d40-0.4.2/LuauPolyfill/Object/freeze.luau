local _ = require(script.Parent.Parent.types)

return function(Tbl)
	return (table.freeze(Tbl))
end
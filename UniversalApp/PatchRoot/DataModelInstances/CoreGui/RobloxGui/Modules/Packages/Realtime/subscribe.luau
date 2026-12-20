return function(p1, p2)
	return require(script.Parent.Connection.getRealtime)().subscribe(p1, p2)
end
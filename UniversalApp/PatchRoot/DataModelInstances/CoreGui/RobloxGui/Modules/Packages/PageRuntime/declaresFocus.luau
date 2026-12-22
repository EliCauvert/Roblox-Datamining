local _ = script.Parent.Parent

return function(p1, p2)
	return require(script.Parent.ViewModelTree).declaresFocus(p1, p2)
end
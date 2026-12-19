local _ = script.Parent.Parent

return function(p1)
	return require(script.Parent.ViewModelTree).defaultFocusRefBoxOf(p1)
end
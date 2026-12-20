return function(p1): string
	return if p1 and p1.options.split == "left" then "splitLeft" else "splitRight"
end
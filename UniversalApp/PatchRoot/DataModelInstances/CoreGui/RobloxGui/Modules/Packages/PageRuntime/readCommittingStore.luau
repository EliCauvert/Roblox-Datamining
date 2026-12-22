return function(p1)
	return if p1.commit == nil or p1.adopt == nil or p1.getCommitted == nil then nil else p1
end
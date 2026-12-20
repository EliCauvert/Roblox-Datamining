return table.freeze({
	request = function(_, Callback: (any) -> (), _)
		Callback({ kind = "Local" })
		
		return function() end
	end
})
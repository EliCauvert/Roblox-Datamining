return function(Callback: (any, any) -> (), Source, p1, ...)
	local Success, Result = pcall(p1, ...)
	
	if not Success then
		Callback(tostring(Result), { source = Source })
	end
end
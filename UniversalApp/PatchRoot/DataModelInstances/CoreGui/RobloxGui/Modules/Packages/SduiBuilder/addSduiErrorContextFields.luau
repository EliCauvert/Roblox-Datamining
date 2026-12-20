return function(p1, p2)
	if p2 then
		local ErrorContext = if p2.fullName == nil then p2.errorContext else p2
		
		if ErrorContext then
			p1.fullName = ErrorContext.fullName
			p1.rctPath = ErrorContext.rctPath
			p1.templateId = ErrorContext.templateId
		end
	end
end
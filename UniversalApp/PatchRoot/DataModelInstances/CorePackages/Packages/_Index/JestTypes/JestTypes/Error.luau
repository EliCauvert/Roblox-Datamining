local ErrorModule = {}
ErrorModule.__index = ErrorModule

function ErrorModule.new(p1)
	-- upvalues: ErrorModule (copy)
	local self = setmetatable({}, ErrorModule)
	self.message = p1 or ""
	self.name = "Error"
	self.stack = debug.traceback(p1, 2)
	
	return self
end

function ErrorModule.__tostring(p1)
	return if p1.name and p1.message and #p1.message > 0 then p1.name .. ": " .. p1.message elseif p1.name then p1.name else "Error"
end

return ErrorModule
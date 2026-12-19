local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local GetTypeFunction = require(Parent1.JestGetType).getType
local RedactStackTraceFunction = require(Parent1.RobloxShared).redactStackTrace
local _ = require(Parent.Types)
local RedactStackTracesModule = {}

function RedactStackTracesModule.serialize(p1, Tbl, p2, p3: number, p4, Callback)
	-- upvalues: GetTypeFunction (copy), RedactStackTracesModule (copy), RedactStackTraceFunction (copy)
	local v1 = p3 + 1
	local Type = GetTypeFunction(p1)
	
	if Type == "string" then
		local Copy = table.clone(Tbl)
		Copy.plugins = table.clone(Copy.plugins)
		table.remove(Copy.plugins, table.find(Copy.plugins, RedactStackTracesModule))
		local CallbackResult = Callback(p1, Copy, p2, v1, p4)
		
		if Tbl.redactStackTracesInStrings then
			CallbackResult = RedactStackTraceFunction(CallbackResult)
		end
		return CallbackResult
	elseif Type ~= "error" then
		error("not supported")
		
		return
	else
		local Copy = table.clone(Tbl)
		Copy.plugins = table.clone(Copy.plugins)
		table.remove(Copy.plugins, table.find(Copy.plugins, RedactStackTracesModule))
		
		return (RedactStackTraceFunction((Callback(p1, Copy, p2, v1, p4))))
	end
end

function RedactStackTracesModule.test(p1): boolean
	-- upvalues: GetTypeFunction (copy)
	local Type = GetTypeFunction(p1)
	
	return Type == "error" or Type == "string"
end

return RedactStackTracesModule
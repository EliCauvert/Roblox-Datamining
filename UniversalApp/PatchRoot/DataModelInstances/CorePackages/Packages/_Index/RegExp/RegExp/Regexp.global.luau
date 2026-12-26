-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local RegExModule = require(script.Parent.RegEx)
local T = {}
local Metatable = {
	__index = T,
	__tostring = function(p1): string
		return (tostring(p1._innerRegEx))
	end
}

function T.exec(p1, Input)
	local MatchResult = p1._innerRegEx:match(Input)
	
	if not MatchResult then
		return nil
	end
	local SpanResult = MatchResult:span()
	local GrouparrResult = MatchResult:grouparr()
	local List = { GrouparrResult[0] }
	
	for i = 1, GrouparrResult.n do
		List[i + 1] = GrouparrResult[i]
	end
	List.n = GrouparrResult.n + 1
	List.index = SpanResult
	List.input = Input
	
	return List
end

function T.test(p2, Input): boolean
	return p2:exec(Input) ~= nil
end

return (setmetatable(T, {
	__call = function(_, Source, p2)
		-- upvalues: RegExModule (copy), Metatable (copy)
		local p3 = p2 or ""
		
		return (setmetatable({
			source = Source,
			ignoreCase = p3:find("i") ~= nil,
			global = p3:find("g") ~= nil,
			multiline = p3:find("m") ~= nil,
			_innerRegEx = RegExModule.new(Source, p3)
		}, Metatable))
	end
}))
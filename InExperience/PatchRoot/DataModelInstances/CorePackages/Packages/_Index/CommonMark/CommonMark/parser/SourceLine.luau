-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local SourceSpanModule = require(script:FindFirstAncestor("CommonMark").node.SourceSpan)
local SubFunction = string.sub
local Module = {}
Module.__index = Module

local function new(_content, _sourceSpan) --[[ Line: 25 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Module (copy)
	return (setmetatable({ _content = _content, _sourceSpan = _sourceSpan }, Module))
end

function Module.of(Content, OfResult)
	-- upvalues: Module (copy), new (copy)
	return new(Content, OfResult)
end

function Module.getContent(p1)
	return p1._content
end

function Module.getSourceSpan(p1)
	return p1._sourceSpan
end

function Module.substring(p1, p2: number, p3: number)
	-- upvalues: SubFunction (copy), SourceSpanModule (copy), Module (copy)
	local Content = p1._content
	
	if p2 < 0 or p3 < p2 or #Content < p3 then
		error(`begin {p2}, end {p3}, length {#Content}`)
	end
	local SubResult = SubFunction(Content, p7 + 1, p8)
	local OfResult = nil
	local SourceSpan = p6._sourceSpan
	
	if SourceSpan ~= nil then
		local A = p8 - p7
		
		if A ~= 0 then
			local NewColumnIndex = SourceSpan:getColumnIndex() + p7
			local NewInputIndex = SourceSpan:getInputIndex() + p7
			OfResult = SourceSpanModule.of(SourceSpan:getLineIndex(), NewColumnIndex, NewInputIndex, A)
		end
	end
	return Module.of(SubResult, OfResult)
end

return Module
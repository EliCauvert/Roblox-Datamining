-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local _ = require(script:FindFirstAncestor("CommonMark").renderer.html.UrlSanitizer)
local ByteFunction = string.byte
local GsubFunction = string.gsub
local LowerFunction = string.lower
local SubFunction = string.sub
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return Module.newCollection({ "http", "https", "mailto", "data" })
end

function Module.newCollection(List)
	-- upvalues: Module (copy)
	local _protocols = {}
	
	for _, Value in ipairs(List) do
		_protocols[Value] = true
	end
	return (setmetatable({ _protocols = _protocols }, Module))
end

function Module:sanitizeLinkUrl(p1)
	-- upvalues: ByteFunction (copy), GsubFunction (copy), LowerFunction (copy), SubFunction (copy)
	local StripHtmlSpacesResult = self:stripHtmlSpaces(p1)
	
	for i = 0, #StripHtmlSpacesResult - 1 do
		local ByteResult = ByteFunction(StripHtmlSpacesResult, i + 1)
		
		if ByteResult == 47 or ByteResult == 35 then break end
		if ByteResult == 63 then
			return StripHtmlSpacesResult
		end
		if ByteResult ~= 58 then
			continue
		end
		local v1 = GsubFunction(LowerFunction((SubFunction(StripHtmlSpacesResult, 1, i))), "K", "k")
		
		if self._protocols[v1] then break end
		return ""
	end
	return StripHtmlSpacesResult
end

function Module:sanitizeImageUrl(p2)
	return self:sanitizeLinkUrl(p2)
end

function Module.stripHtmlSpaces(p2, p3)
	-- upvalues: ByteFunction (copy), SubFunction (copy)
	local Count = 0
	local CountP6 = #p3
	while Count < CountP6 and p2:isHtmlSpace(ByteFunction(p3, CountP6 - 1 + 1)) do
		CountP6 -= 1
	end
	while Count < CountP6 and p2:isHtmlSpace(ByteFunction(p3, Count + 1)) do
		Count += 1
	end
	return if Count == 0 and CountP6 == #p3 then p3 else SubFunction(p3, Count + 1, CountP6)
end

function Module:isHtmlSpace(p4): boolean
	return p4 == 32 or (p4 == 9 or (p4 == 10 or (p4 == 12 or p4 == 13)))
end

return Module
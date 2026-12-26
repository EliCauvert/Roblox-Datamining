-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local function getBaseLanguage(p1)
	return p1:match("^(%w+)[-_]")
end

local Module = {}
Module.__index = Module

function Module.new(_translations)
	-- upvalues: Module (copy)
	local Data = { _translations = _translations }
	setmetatable(Data, Module)
	
	return Data
end

function Module:addTranslations(_translations)
	self._translations = _translations
end

function Module:getRelevantLanguages()
	local List = {}
	table.insert(List, self)
	local W = self:match("^(%w+)[-_]")
	
	if W then
		table.insert(List, W)
	end
	table.insert(List, "en-us")
	
	return List
end

function Module:_getSourceString(W, p1)
	local Translation = self._translations[W]
	
	return if Translation then Translation[p1] else nil
end

function Module:getString(p1, p2, p3)
	local SourceString = self:_getSourceString(p1, p2)
	local W = p1:match("^(%w+)[-_]")
	local SourceString1 = if W then self:_getSourceString(W, p2) else nil
	local EnUs = self:_getSourceString("en-us", p2)
	local SourceString2 = SourceString or (SourceString1 or EnUs)
	
	if not SourceString2 then
		error(("Couldn't find value for translation key %q!\nTried these languages: %s, %s, %s"):format(p2, p1, W, "en-us"), 2)
	end
	return if p3 then SourceString2:gsub("{(.-)}", p3) else SourceString2
end

return Module
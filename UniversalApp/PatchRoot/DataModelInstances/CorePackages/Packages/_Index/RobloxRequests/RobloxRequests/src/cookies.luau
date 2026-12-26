-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script.Parent.Parent
local Lib = Parent.lib
local JsonModule = require(Parent.src.json)
local UrlModule = require(Lib.url)

local function maybe_number(p1): number
	return tonumber(p1) or p1
end

local function trim(p1)
	local p2 = p1 or ""
	while p2:sub(1, 1) == " " do
		p2 = p2:sub(2)
	end
	while p2:sub(-1, -1) == " " do
		p2 = p2:sub(1, -2)
	end
	return p2
end

local Module1 = {}
Module1.__index = Module1

function Module1.new(Name, Value, p3)
	-- upvalues: Module1 (copy)
	local Meta = setmetatable({}, Module1)
	local p4 = p3 or {}
	Meta.name = Name
	Meta.value = Value
	Meta.domain = p4.domain or ""
	Meta.path = p4.path or ""
	
	return Meta
end

function Module1:fromSet()
	-- upvalues: trim (copy), Module1 (copy)
	local T = {}
	local v1 = self:split(";")
	local v2 = v1[1]:split("=")
	local TrimResult = trim(v2[1])
	local TrimResult1 = trim(v2[2])
	
	for i = 2, #v1 do
		local v3 = v1[i]:split("=")
		T[trim(v3[1]):lower()] = trim(v3[2])
	end
	return Module1.new(TrimResult, TrimResult1, T)
end

function Module1:matches(p3): boolean
	-- upvalues: UrlModule (copy)
	if not self.domain then
		return true
	end
	local ParseResult = UrlModule.parse(p3)
	
	if self.domain:sub(1, 1) == "." then
		if ParseResult.host:sub(-#self.domain, -1) ~= self.domain and ParseResult.host ~= self.domain:sub(2) then
			return false
		end
	elseif ParseResult.host ~= self.domain then
		return false
	end
	return not self.path or not ParseResult.path:sub(1, #self.path) ~= self.path
end

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta.__cookiejar = true
	Meta.cookies = {}
	
	return Meta
end

function Module:insert(Name, p3, p4)
	-- upvalues: Module1 (copy)
	self.cookies[Name] = Module1.new(Name, p3, p4)
	
	return self
end

function Module:SetCookie(p3)
	-- upvalues: Module1 (copy)
	local FromSetResult = Module1.fromSet(p3)
	self.cookies[FromSetResult.name] = FromSetResult
end

function Module:delete(p3)
	self.cookies[p3] = nil
end

function Module.string(p3, _): string
	local Text = ""
	
	for _, Cooky in pairs(p3.cookies) do
		if Text then
			Text ..= "; "
		end
		Text ..= ("%s=%s"):format(Cooky.name, Cooky.value)
	end
	return Text
end

function Module:__tostring()
	-- upvalues: JsonModule (copy)
	return JsonModule.enc(self.domains)
end

return Module
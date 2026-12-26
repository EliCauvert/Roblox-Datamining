-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local Parent = script.Parent.Parent
local Lib = Parent.lib
local _ = Parent.src
local HttpService = game:GetService("HttpService")
local MimetypesModule = require(Lib.mimetypes)
local B64Module = require(Lib.b64)

local function randomString(A): string
	local Text = ""
	
	for _ = 1, A do
		Text ..= string.char(math.random(97, 122))
	end
	return Text
end

local Module = {}
Module.__index = Module

function Module.new(...)
	-- upvalues: Module (copy), MimetypesModule (copy)
	local Meta = setmetatable({}, Module)
	Meta.__IsFile = true
	Meta.name = "unknown"
	Meta.content = ""
	Meta.content_type = nil
	local List = { ... }
	
	if #List == 1 then
		Meta.content = List[1]
	elseif #List >= 2 then
		Meta.name = List[1]
		Meta.content = List[2]
		Meta.content_type = List[3]
	end
	if not Meta.content_type then
		local v1 = Meta.name:split(".")
		Meta.content_type = MimetypesModule[v1[#v1]:lower()] or "text/plain"
	end
	if type(Meta.content) ~= "string" then
		error(("[http] Invalid file content for file %s"):format(Meta.name))
	end
	return Meta
end

function Module:__tostring(): string
	return ("File('%s', '%s')"):format(self.name, self.content_type)
end

local Module1 = {}
Module1.__index = Module1

function Module1.new(p1)
	-- upvalues: Module1 (copy), randomString (copy)
	local Meta = setmetatable({}, Module1)
	Meta.__FormData = true
	local p2 = p1 or {}
	Meta.boundary = "--FormBoundary-" .. randomString(28)
	Meta.content_type = "application/x-www-form-urlencoded"
	Meta.fields = {}
	
	for i, Value in pairs(p2) do
		Meta:AddField(i, Value)
	end
	return Meta
end

function Module1:AddField(Name, Value)
	if Value.__IsFile then
		self.content_type = "multipart/form-data; boundary=\"" .. self.boundary .. "\""
	end
	table.insert(self.fields, { Name = Name, Value = Value })
end

function Module1:build(): string
	-- upvalues: HttpService (copy), B64Module (copy)
	local Text = ""
	
	if self.content_type == "application/x-www-form-urlencoded" then
		for _, Field in ipairs(self.fields) do
			if Field.Value.__IsFile then
				error("[http] URL encoded forms cannot contain any files")
			end
			if Field.Name:find("=") or Field.Name:find("&") then
				error("[http] Form field names must not contain '=' or '&'")
			end
			if type(Field.Value) == "table" then
				for _, Value in ipairs(Field.Value) do
					if #Text > 0 then
						Text ..= "&"
					end
					Text ..= Field.Name .. "=" .. HttpService:UrlEncode(Value)
				end
			else
				if #Text > 0 then
					Text ..= "&"
				end
				Text ..= Field.Name .. "=" .. HttpService:UrlEncode(Field.Value)
			end
		end
		return Text
	else
		for _, Field in pairs(self.fields) do
			local Value = Field.Value
			local Text1 = (Text .. "--" .. self.boundary .. "\r\n") .. ("Content-Disposition: form-data; name=\"%s\""):format(Field.Name)
			
			if Field.Value.__IsFile then
				Value = Field.Value.content
				Text1 = (Text1 .. ("; filename=\"%s\""):format(Field.Value.name)) .. "\r\nContent-Type: " .. Field.Value.content_type
				
				if Field.Value.content_type:sub(1, 5) ~= "text/" then
					Value = B64Module.encode(Value)
					Text1 ..= "\r\nContent-Transfer-Encoding: base64"
				end
			end
			Text = Text1 .. "\r\n\r\n" .. Value .. "\r\n"
		end
		return Text .. "--" .. self.boundary .. "--"
	end
end

return { FormData = Module1, File = Module }
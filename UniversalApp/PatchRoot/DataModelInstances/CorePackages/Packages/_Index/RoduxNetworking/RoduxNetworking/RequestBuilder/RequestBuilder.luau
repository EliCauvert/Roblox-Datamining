-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local CryoModule = require(script.Parent.Cryo)
local Module1 = {}
Module1.__index = Module1

function Module1.new(p1, JoinResult, IdsDelimiter)
	-- upvalues: Module1 (copy)
	return (setmetatable({
		ids = Module1.makeArray(JoinResult),
		delimiter = IdsDelimiter
	}, p1))
end

function Module1:setIds(p1)
	-- upvalues: Module1 (copy)
	self.ids = Module1.makeArray(p1)
end

function Module1.makeArray(p1)
	return if type(p1) == "table" then p1 else { p1 }
end

function Module1:__tostring(): string
	return table.concat(self.ids, self.delimiter)
end

local Module = {}
Module.__index = Module

function Module.new(Text: string, p1)
	-- upvalues: Module (copy)
	local Data = {
		configurableIds = nil,
		idsDelimiter = ",",
		statusIds = nil,
		baseUrl = Text:gsub("/*$", ""),
		args = {},
		pathElements = {},
		namedIds = {},
		options = { queryArgs = nil, postBody = nil, headers = nil },
		useExpandedForm = {},
		additionalData = p1 or {}
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:path(Text: string)
	table.insert(self.pathElements, (Text:gsub("^/", ""):gsub("/$", "")))
	
	return self
end

function Module:id(p1, p2)
	-- upvalues: Module1 (copy)
	if not p2 and #self.pathElements < 1 then
		warn("Cannot name id or ids because there is no leading path segment and no name is provided")
	end
	self.namedIds[p2 or self.pathElements[#self.pathElements]] = p1
	self.configurableIds = Module1:new(p1, self.idsDelimiter)
	table.insert(self.pathElements, self.configurableIds)
	
	return self
end

function Module:queryArgWithIds(p1, p2)
	-- upvalues: CryoModule (copy), Module1 (copy)
	local JoinResult = CryoModule.List.join(p2, self.namedIds[p1] or {})
	self.namedIds[p1] = JoinResult
	self.configurableIds = Module1:new(JoinResult, self.idsDelimiter)
	self.args = CryoModule.Dictionary.join(self.args, { [p1] = self.configurableIds })
	
	return self
end

function Module:expandedQueryArgsWithIds(p1, p2)
	self.useExpandedForm[p1] = true
	self:queryArgWithIds(p1, p2)
	
	return self
end

function Module:queryArgs(p1)
	-- upvalues: CryoModule (copy)
	self.args = CryoModule.Dictionary.join(self.args, p1)
	self.options.queryArgs = CryoModule.Dictionary.join(p1, self.options.queryArgs or {})
	
	return self
end

function Module:body(PostBody)
	self.options.postBody = PostBody
	
	return self
end

function Module:headers(Headers)
	self.options.headers = Headers
	
	return self
end

function Module.makeKeyMapper(p1)
	return function(p2)
		-- upvalues: p1 (copy)
		return p1:getStatusIds() and p1:makeStatusUrl(p2) or p1:makeNamedIdsUrl(p2)
	end
end

function Module:_normalize(Text: string): string
	return Text:gsub("/+", "/")
end

function Module:makeUri()
	local Text = ""
	
	for _, PathElement in ipairs(self.pathElements) do
		Text ..= "/" .. tostring(PathElement)
	end
	return self:_normalize(Text)
end

local function concatArguments(Text, p1, p2, UseExpandedFormEntry)
	-- upvalues: concatArguments (copy)
	if not UseExpandedFormEntry then
		local Text1 = tostring(p1) .. "=" .. tostring(p2)
		
		return if Text:len() > 1 then Text .. "&" .. Text1 else Text1
	end
	for _, Id in pairs(p2.ids) do
		Text = concatArguments(Text, p1, Id)
	end
	return Text
end

function Module:makeQueryArgs(p3, p4): string
	-- upvalues: concatArguments (copy)
	self:_plugInConfigurableIds(p3)
	local Text = ""
	
	for i, Arg in pairs(self.args) do
		if p4 and self.namedIds[i] or not p4 then
			Text = concatArguments(Text, i, Arg, self.useExpandedForm[i])
		end
	end
	return if Text:len() > 1 then "?" .. Text else ""
end

function Module:makeUrl(p5, p6): string
	self:_plugInConfigurableIds(p5)
	
	return self.baseUrl .. self:makeUri() .. self:makeQueryArgs(p5, p6)
end

function Module:makeStatusUrl(p5): string
	local Text = self.baseUrl .. self:makeUri()
	
	if not p5 then
		return Text
	end
	local v1 = ""
	
	for i, Value in pairs(type(p5) == "table" and p5 or { p5 }) do
		v1 = i > 1 and v1 .. "&" .. Value or Value
	end
	return Text .. "?" .. v1
end

function Module:makeNamedIdsUrl(p6)
	return self:makeUrl(p6, true)
end

function Module:makeOptions()
	return self.options
end

function Module:_plugInConfigurableIds(p6)
	if p6 ~= nil and self.configurableIds then
		self.configurableIds:setIds(p6)
	end
end

function Module.getIds(p6)
	return if p6.configurableIds and p6.configurableIds.ids then p6.configurableIds.ids elseif p6.statusIds then p6.statusIds else {}
end

function Module:getNamedIds()
	return self.namedIds
end

function Module:setStatusIds(p6)
	-- upvalues: CryoModule (copy)
	if self.configurableIds then
		warn("Cannot set statusIds because ids already provided in URl")
		
		return self
	else
		self.statusIds = CryoModule.List.join(self.statusIds or {}, p6)
		
		return self
	end
end

function Module.getStatusIds(p6)
	return if p6.configurableIds then nil else p6.statusIds
end

function Module:getAdditionalData()
	return self.additionalData or {}
end

return Module
local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.renderer.html.HtmlNodeRendererContext)
local _ = require(CommonMark.renderer.html.HtmlWriter)
local LinkedHashMapModule = require(CommonMark.internal.port.LinkedHashMap)
local _ = require(CommonMark.node.Node)
local _ = require(CommonMark.ext.gfm.tables.TableBlock)
local _ = require(CommonMark.ext.gfm.tables.TableBody)
local _ = require(CommonMark.ext.gfm.tables.TableCell)
local _ = require(CommonMark.ext.gfm.tables.TableHead)
local _ = require(CommonMark.ext.gfm.tables.TableRow)
local self = setmetatable({}, {
	__index = require(CommonMark.ext.gfm.tables.internal.TableNodeRenderer)
})
self.__index = self
local config = { LEFT = "left", CENTER = "center", RIGHT = "right" }

function self.new(_context)
	-- upvalues: self (copy)
	return (setmetatable({ _htmlWriter = _context:getWriter(), _context = _context }, self))
end

local function getAttributes(p1, p2, p3)
	-- upvalues: LinkedHashMapModule (copy)
	return p1._context:extendAttributes(p2, p3, LinkedHashMapModule.of())
end

local function getCellAttributes(p1, p2, Th)
	-- upvalues: LinkedHashMapModule (copy), config (copy)
	local Alignment = p2.alignment
	
	if Alignment == nil then
		return p1._context:extendAttributes(p2, Th, LinkedHashMapModule.of())
	else
		local NewLinkedHashMap = LinkedHashMapModule.new()
		NewLinkedHashMap:put("align", config[Alignment])
		
		return p1._context:extendAttributes(p2, Th, NewLinkedHashMap)
	end
end

function self:renderBlock(p1)
	-- upvalues: getAttributes (copy)
	self._htmlWriter:line()
	self._htmlWriter:tag("table", getAttributes(self, p1, "table"))
	self:renderChildren(p1)
	self._htmlWriter:tag("/table")
	self._htmlWriter:line()
end

function self:renderHead(p1)
	-- upvalues: getAttributes (copy)
	self._htmlWriter:line()
	self._htmlWriter:tag("thead", getAttributes(self, p1, "thead"))
	self:renderChildren(p1)
	self._htmlWriter:tag("/thead")
	self._htmlWriter:line()
end

function self:renderBody(p1)
	-- upvalues: getAttributes (copy)
	self._htmlWriter:line()
	self._htmlWriter:tag("tbody", getAttributes(self, p1, "tbody"))
	self:renderChildren(p1)
	self._htmlWriter:tag("/tbody")
	self._htmlWriter:line()
end

function self:renderRow(p1)
	-- upvalues: getAttributes (copy)
	self._htmlWriter:line()
	self._htmlWriter:tag("tr", getAttributes(self, p1, "tr"))
	self:renderChildren(p1)
	self._htmlWriter:tag("/tr")
	self._htmlWriter:line()
end

function self:renderCell(p1)
	-- upvalues: getCellAttributes (copy)
	local Th: string = if p1.header then "th" else "td"
	self._htmlWriter:line()
	self._htmlWriter:tag(Th, getCellAttributes(self, p1, Th))
	self:renderChildren(p1)
	self._htmlWriter:tag("/" .. Th)
	self._htmlWriter:line()
end

function self:renderChildren(p1)
	local FirstChild = p1:getFirstChild()
	while FirstChild ~= nil do
		local Next = FirstChild:getNext()
		self._context:render(FirstChild)
		FirstChild = Next
	end
end

return self
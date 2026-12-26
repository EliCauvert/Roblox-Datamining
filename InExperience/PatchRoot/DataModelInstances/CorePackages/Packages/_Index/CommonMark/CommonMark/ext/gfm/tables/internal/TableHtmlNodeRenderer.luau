-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.renderer.html.HtmlNodeRendererContext)
local _ = require(CommonMark.renderer.html.HtmlWriter)
local LinkedHashMapModule = require(CommonMark.internal.port.LinkedHashMap)
local _ = require(CommonMark.node.Node)
local _ = require(CommonMark.ext.gfm.tables.TableBlock)
local _ = require(CommonMark.ext.gfm.tables.TableBody)
local _ = require(CommonMark.ext.gfm.tables.TableCell)
local _ = require(CommonMark.ext.gfm.tables.TableHead)
local TableNodeRendererModule = require(CommonMark.ext.gfm.tables.internal.TableNodeRenderer)
local _ = require(CommonMark.ext.gfm.tables.TableRow)
local Meta = setmetatable({}, { __index = TableNodeRendererModule })
Meta.__index = Meta
local Config = { LEFT = "left", CENTER = "center", RIGHT = "right" }

function Meta.new(_context)
	-- upvalues: Meta (copy)
	return (setmetatable({ _htmlWriter = _context:getWriter(), _context = _context }, Meta))
end

local function getAttributes(p1, p2, p3)
	-- upvalues: LinkedHashMapModule (copy)
	return p1._context:extendAttributes(p2, p3, LinkedHashMapModule.of())
end

local function getCellAttributes(p1, p2, Th)
	-- upvalues: LinkedHashMapModule (copy), Config (copy)
	local Alignment = p2.alignment
	
	if Alignment == nil then
		return p1._context:extendAttributes(p2, Th, LinkedHashMapModule.of())
	else
		local NewLinkedHashMap = LinkedHashMapModule.new()
		NewLinkedHashMap:put("align", Config[Alignment])
		
		return p1._context:extendAttributes(p2, Th, NewLinkedHashMap)
	end
end

function Meta:renderBlock(p1)
	-- upvalues: getAttributes (copy)
	self._htmlWriter:line()
	self._htmlWriter:tag("table", getAttributes(self, p1, "table"))
	self:renderChildren(p1)
	self._htmlWriter:tag("/table")
	self._htmlWriter:line()
end

function Meta:renderHead(p1)
	-- upvalues: getAttributes (copy)
	self._htmlWriter:line()
	self._htmlWriter:tag("thead", getAttributes(self, p1, "thead"))
	self:renderChildren(p1)
	self._htmlWriter:tag("/thead")
	self._htmlWriter:line()
end

function Meta:renderBody(p1)
	-- upvalues: getAttributes (copy)
	self._htmlWriter:line()
	self._htmlWriter:tag("tbody", getAttributes(self, p1, "tbody"))
	self:renderChildren(p1)
	self._htmlWriter:tag("/tbody")
	self._htmlWriter:line()
end

function Meta:renderRow(p1)
	-- upvalues: getAttributes (copy)
	self._htmlWriter:line()
	self._htmlWriter:tag("tr", getAttributes(self, p1, "tr"))
	self:renderChildren(p1)
	self._htmlWriter:tag("/tr")
	self._htmlWriter:line()
end

function Meta:renderCell(p1)
	-- upvalues: getCellAttributes (copy)
	local Th: string = if p1.header then "th" else "td"
	self._htmlWriter:line()
	self._htmlWriter:tag(Th, getCellAttributes(self, p1, Th))
	self:renderChildren(p1)
	self._htmlWriter:tag("/" .. Th)
	self._htmlWriter:line()
end

function Meta:renderChildren(p1)
	local FirstChild = p1:getFirstChild()
	while FirstChild ~= nil do
		local Next = FirstChild:getNext()
		self._context:render(FirstChild)
		FirstChild = Next
	end
end

return Meta
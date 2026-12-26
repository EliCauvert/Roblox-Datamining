-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.parser.InlineParserContext)
local _ = require(CommonMark.parser.beta.LinkInfo)
local _ = require(CommonMark.parser.beta.LinkProcessor)
local LinkResultModule = require(CommonMark.parser.beta.LinkResult)
local NodesModule = require(CommonMark.node.Nodes)
local _ = require(CommonMark.parser.beta.Scanner)
local Module = {}
Module.__index = Module

function Module.new(Enabled, Enabled1)
	-- upvalues: Module (copy)
	return (setmetatable({
		_linkEnabled = Enabled ~= false,
		_imageEnabled = Enabled1 ~= false
	}, Module))
end

local function process(p1, p2, p3, Destination, Title)
	-- upvalues: LinkResultModule (copy), NodesModule (copy)
	local MarkerResult = p2:marker()
	
	if MarkerResult ~= nil and MarkerResult.literal == "!" and p1._imageEnabled then
		return LinkResultModule.wrapTextIn(NodesModule.Image(Destination, Title), p3:position()):includeMarker()
	elseif p1._linkEnabled then
		return LinkResultModule.wrapTextIn(NodesModule.Link(Destination, Title), p3:position())
	else
		return LinkResultModule.none()
	end
end

function Module.process(p1, p2, p3, p4)
	-- upvalues: process (copy), LinkResultModule (copy)
	if p2:destination() ~= nil then
		return process(p1, p2, p3, p2:destination(), p2:title())
	end
	local LabelResult = p2:label()
	local LinkReferenceDefinition = p4:getDefinition("LinkReferenceDefinition", if LabelResult == nil or LabelResult == "" then p2:text() else LabelResult)
	
	if LinkReferenceDefinition == nil then
		return LinkResultModule.none()
	else
		return process(p1, p2, p3, LinkReferenceDefinition.destination, LinkReferenceDefinition.title)
	end
end

return Module
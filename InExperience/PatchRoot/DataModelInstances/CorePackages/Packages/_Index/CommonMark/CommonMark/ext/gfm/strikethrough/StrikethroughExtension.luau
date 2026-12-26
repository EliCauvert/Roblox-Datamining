-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.Extension)
local StrikethroughDelimiterProcessorModule = require(CommonMark.ext.gfm.strikethrough.internal.StrikethroughDelimiterProcessor)
local Module = {}
local Module1 = {}
Module1.__index = Module1

local function new(p1)
	-- upvalues: StrikethroughDelimiterProcessorModule (copy), CommonMark (copy)
	local RequireTwoTildes = p1._requireTwoTildes
	
	return {
		extendParser = function(p2)
			-- upvalues: StrikethroughDelimiterProcessorModule (upval), RequireTwoTildes (copy)
			p2:customDelimiterProcessor(StrikethroughDelimiterProcessorModule.new(RequireTwoTildes))
		end,
		extendHtmlRenderer = function(p2)
			-- upvalues: CommonMark (upval)
			local StrikethroughHtmlNodeRendererModule = require(CommonMark.ext.gfm.strikethrough.internal.StrikethroughHtmlNodeRenderer)
			p2:nodeRendererFactory({
				create = function(_, p3)
					-- upvalues: StrikethroughHtmlNodeRendererModule (copy)
					return StrikethroughHtmlNodeRendererModule.new(p3)
				end
			})
		end
	}
end

function Module.create()
	-- upvalues: Module (copy)
	return Module.builder():build()
end

function Module.builder()
	-- upvalues: Module1 (copy)
	return Module1.new()
end

function Module1.new()
	-- upvalues: Module1 (copy)
	return (setmetatable({ _requireTwoTildes = false }, Module1))
end

function Module1:requireTwoTildes(_requireTwoTildes)
	self._requireTwoTildes = _requireTwoTildes
	
	return self
end

function Module1.build(p1)
	-- upvalues: new (copy)
	return (new(p1))
end

Module.Builder = Module1

return Module
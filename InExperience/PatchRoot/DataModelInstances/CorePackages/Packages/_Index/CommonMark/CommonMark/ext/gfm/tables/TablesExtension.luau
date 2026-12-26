-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.Extension)
local TableBlockParserModule = require(CommonMark.ext.gfm.tables.internal.TableBlockParser)
local Module = { DEFAULT_MAX_CELLS = 1000000 }
local Module1 = {}
Module1.__index = Module1

local function new(p1)
	-- upvalues: TableBlockParserModule (copy), CommonMark (copy)
	local MaxCells = p1._maxCells
	
	return {
		extendParser = function(p2)
			-- upvalues: TableBlockParserModule (upval), MaxCells (copy)
			p2:customBlockParserFactory(TableBlockParserModule.Factory.new(MaxCells))
		end,
		extendHtmlRenderer = function(p2)
			-- upvalues: CommonMark (upval)
			local TableHtmlNodeRendererModule = require(CommonMark.ext.gfm.tables.internal.TableHtmlNodeRenderer)
			p2:nodeRendererFactory({
				create = function(_, p3)
					-- upvalues: TableHtmlNodeRendererModule (copy)
					return TableHtmlNodeRendererModule.new(p3)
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
	return (setmetatable({ _maxCells = 1000000 }, Module1))
end

function Module1:maxCells(_maxCells)
	self._maxCells = _maxCells
	
	return self
end

function Module1.build(p1)
	-- upvalues: new (copy)
	return (new(p1))
end

Module.Builder = Module1

return Module
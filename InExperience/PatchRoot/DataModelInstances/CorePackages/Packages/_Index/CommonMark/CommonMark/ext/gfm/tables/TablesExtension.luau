local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.Extension)
local TableBlockParserModule = require(CommonMark.ext.gfm.tables.internal.TableBlockParser)
local TablesExtensionModule = { DEFAULT_MAX_CELLS = 1000000 }
local Module = {}
Module.__index = Module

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

function TablesExtensionModule.create()
	-- upvalues: TablesExtensionModule (copy)
	return TablesExtensionModule.builder():build()
end

function TablesExtensionModule.builder()
	-- upvalues: Module (copy)
	return Module.new()
end

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({ _maxCells = 1000000 }, Module))
end

function Module:maxCells(_maxCells)
	self._maxCells = _maxCells
	
	return self
end

function Module.build(p1)
	-- upvalues: new (copy)
	return (new(p1))
end

TablesExtensionModule.Builder = Module

return TablesExtensionModule
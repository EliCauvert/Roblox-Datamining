local CatalogModule = require(script.Parent.catalog)
local LogStubModule = require(script.Parent.logStub)
local SignalsModule = require(script:FindFirstAncestor("RoseChrome").Parent.Signals)
local OpenRoseSheetModule = require(script.Parent.openRoseSheet)

return function()
	-- upvalues: SignalsModule (copy), CatalogModule (copy), OpenRoseSheetModule (copy), LogStubModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal({})
	
	return {
		pill = CatalogModule.pill,
		onActivate = function(p1)
			-- upvalues: OpenRoseSheetModule (upval), LogStubModule (upval)
			if p1 == "menu" then
				OpenRoseSheetModule("MenuButton")
				
				return
			else
				LogStubModule(p1)
			end
		end,
		keepOutAreas = Signal,
		reportKeepOutArea = function(Id, Position, Size)
			-- upvalues: Signal (copy), Signal2 (copy)
			local List = { { id = Id, position = Position, size = Size } }
			
			for _, value in Signal(false) do
				if value.id ~= Id then
					table.insert(List, value)
				end
			end
			Signal2(List)
		end,
		removeKeepOutArea = function(Id)
			-- upvalues: Signal (copy), Signal2 (copy)
			local List = {}
			
			for _, value in Signal(false) do
				if value.id ~= Id then
					table.insert(List, value)
				end
			end
			Signal2(List)
		end
	}
end
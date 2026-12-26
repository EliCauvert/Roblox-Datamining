-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local _ = require(SduiCoreSystem.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiCoreSystem.addSduiErrorContextFields)

return function(Tbl, p1, p2)
	-- upvalues: AddSduiErrorContextFieldsModule (copy)
	local Copy = table.clone(Tbl)
	local SduiReportError = Copy.__sduiReportError or Tbl.reportError
	local p3 = p1 or Copy.__sduiErrorContext
	Copy.__sduiReportError = SduiReportError
	Copy.__sduiErrorContext = p3
	
	function Copy.reportError(p4, Tbl, p5, ...)
		-- upvalues: p3 (copy), AddSduiErrorContextFieldsModule (upval), p2 (copy), SduiReportError (copy)
		local Copy = table.clone(Tbl)
		
		if not Tbl.fullName and not Tbl.rctPath and not Tbl.templateId and p3 then
			AddSduiErrorContextFieldsModule(Copy, p3)
		end
		Copy.name = Copy.name or p2
		SduiReportError(p4, Copy, p5, ...)
	end
	
	return Copy
end
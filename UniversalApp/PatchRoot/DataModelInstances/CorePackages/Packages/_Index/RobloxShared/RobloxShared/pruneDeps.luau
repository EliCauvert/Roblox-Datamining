local Success = pcall(debug.loadmodule, Instance.new("ModuleScript"))
local CleanLoadStringStackModule = require(script.Parent.cleanLoadStringStack)

return function(Text: string): string?
	-- upvalues: Success (copy), CleanLoadStringStackModule (copy)
	if Text == nil then
		return nil
	end
	local List = {}
	
	for _, value in Text:split("\n") do
		if not value:find("_Index.") then
			if not Success then
				value = CleanLoadStringStackModule(value)
			end
			table.insert(List, value)
		end
	end
	return table.concat(List, "\n")
end
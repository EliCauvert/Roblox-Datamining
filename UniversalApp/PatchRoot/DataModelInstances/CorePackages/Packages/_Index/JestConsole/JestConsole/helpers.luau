local Parent = script.Parent
local InspectFunction = require(Parent.Parent.LuauPolyfill).util.inspect
local _ = require(Parent.types)

function concatRestArgs(List): string
	return if #List > 0 then " " .. table.concat(List, " ") else ""
end

function getFormattedValue(p1, p2)
	-- upvalues: InspectFunction (copy)
	return if type(p1) == "string" then p1 else InspectFunction(p1, p2)
end

function format(...)
	return formatter(nil, ...)
end

function formatWithOptions(p1, p2, ...)
	return formatter(p1, p2, ...)
end

function formatter(p1, Text: string, ...): string
	-- upvalues: InspectFunction (copy)
	local list = { ... }
	local FormattedValues = {}
	local FormattedValues1 = {}
	local InspectResult = nil
	
	if type(Text) == "string" then
		local Sdj, Sdj2 = Text:gsub("%%[sdj%%]", "")
		
		for i, value in pairs(list) do
			Sdj = getFormattedValue(value, p1)
			
			if i <= Sdj2 then
				table.insert(FormattedValues, Sdj)
			else
				table.insert(FormattedValues1, Sdj)
			end
		end
		InspectResult = Text
	else
		InspectResult = InspectFunction(Text, p1)
		
		for _, value1 in pairs(list) do
			table.insert(FormattedValues1, getFormattedValue(value1, p1))
		end
	end
	return string.format(InspectResult, table.unpack(FormattedValues)) .. concatRestArgs(FormattedValues1)
end

return {
	format = format,
	formatWithOptions = formatWithOptions,
	concatRestArgs = concatRestArgs
}
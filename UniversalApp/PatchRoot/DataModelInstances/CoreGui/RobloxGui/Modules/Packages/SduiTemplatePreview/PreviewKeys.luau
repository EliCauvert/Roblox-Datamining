local function join(List): string
	return table.concat(List, "|")
end

return table.freeze({
	SURFACE = "SduiTemplatePreview",
	request = function(p1, ...)
		-- upvalues: join (copy)
		return join({ p1, ... })
	end,
	previewScope = function(p1, p2, p3)
		-- upvalues: join (copy)
		return join({ p1, p2, p3 or "" })
	end,
	seedConfig = function(p1, p2): string
		return `{p1}_{p2}`
	end,
	rootConfig = function(p1, p2): string
		return `{p1}_{p2}`
	end
})
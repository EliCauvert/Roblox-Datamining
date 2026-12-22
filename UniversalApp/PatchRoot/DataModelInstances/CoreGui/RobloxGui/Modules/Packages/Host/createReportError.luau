local function _(Text: string, p1): boolean
	for _, value in string.split(Text, ",") do
		if value == p1 then
			return true
		end
	end
	return false
end

return function(p2)
	local ReportFunction = p2.report
	local GetFlagsFunction = p2.getFlags
	
	return function(p3, Tbl)
		-- upvalues: ReportFunction (copy), GetFlagsFunction (copy)
		if not Tbl or Tbl.muted ~= true then
			ReportFunction(p3, Tbl)
			
			return
		end
		local Flags = GetFlagsFunction()
		local Source = Tbl.source
		
		if type(Source) == "string" then
			local Flag = false
			
			for _, value in string.split(Flags.FStringSuppressMutedErrorKeys, ",") do
				if value == Source then
					Flag = true
					break
				end
			end
			if Flag then return end
		end
		if Flags.FFlagDebugUnmuteLuaErrors then
			error(tostring(p3), 0)
		end
		local Copy = table.clone(Tbl)
		Copy.muted = nil
		Copy.stack = debug.traceback()
		ReportFunction(p3, Copy)
	end
end
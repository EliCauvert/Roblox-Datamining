local SignalsModule = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.Signals)

local function _(Text: string): string
	return if #Text <= 400 then Text else string.sub(Text, 1, 400) .. "…"
end

local function describeDimensions(Tbl): string
	local Copy = table.clone(Tbl)
	local List = {}
	
	for i in Copy do
		table.insert(List, i)
	end
	table.sort(List)
	local List1 = {}
	
	for _, value in List do
		local Entry = Copy[value]
		table.insert(List1, `{value}={if typeof(Entry) == "table" then "{…}" else tostring(Entry)}`)
	end
	return table.concat(List1, " ")
end

return table.freeze({
	create = function(Callback)
		-- upvalues: SignalsModule (copy)
		local Signal, Signal2 = SignalsModule.createSignal({})
		local Tbl = {}
		local Flag = false
		
		local function flush()
			-- upvalues: Flag (ref), Signal2 (copy), Tbl (copy)
			Flag = false
			Signal2(table.clone(Tbl))
		end
		
		local function _()
			-- upvalues: Flag (ref), Callback (copy), flush (copy)
			if not Flag then
				Flag = true
				Callback(flush)
			end
		end
		
		return {
			add = function(p1)
				-- upvalues: Tbl (copy), Flag (ref), Callback (copy), flush (copy)
				table.insert(Tbl, p1)
				
				if not Flag then
					Flag = true
					Callback(flush)
				end
			end,
			clear = function()
				-- upvalues: Tbl (copy), Flag (ref), Callback (copy), flush (copy)
				table.clear(Tbl)
				
				if not Flag then
					Flag = true
					Callback(flush)
				end
			end,
			getEntries = Signal
		}
	end,
	storyError = function(ErrorType, Detail)
		return { source = "story", errorType = ErrorType, detail = Detail }
	end,
	fromLoggerReport = function(ErrorType, p1)
		-- upvalues: describeDimensions (copy)
		local DescribeDimensionsResult: string = describeDimensions(p1)
		
		return {
			source = "logger",
			errorType = ErrorType,
			detail = if #DescribeDimensionsResult <= 400 then DescribeDimensionsResult else string.sub(DescribeDimensionsResult, 1, 400) .. "…"
		}
	end,
	summarize = function(List)
		local List1 = {}
		local t = {}
		
		for _, Entry1 in List do
			local Text: string = `{Entry1.source}\0{Entry1.errorType}\0{Entry1.detail}`
			local Entry = t[Text]
			
			if Entry == nil then
				Entry = { count = 0, entry = Entry1 }
				t[Text] = Entry
				table.insert(List1, Entry)
			end
			Entry.count += 1
		end
		return List1
	end
})
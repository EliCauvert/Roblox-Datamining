local _ = script:FindFirstAncestor("SduiBuilder").Parent
local TemplateLocaleModule = require(script.Parent.templateLocale)
local Frozen = table.freeze({})
local FALLBACK = TemplateLocaleModule.FALLBACK

local function _(p1): string
	return `t/{p1}`
end

local _ = function(p1): string
	return `r/{p1}`
end

local _ = function(p1): string
	return `m/{p1}/n`
end

local _ = function(p1, p2): string
	return `m/{p1}/{p2}`
end

local _ = function(p1, p2): string
	return `l/{p1}/{p2}`
end

local _ = function(List, List1): boolean
	for i, value in List do
		if List1[i] ~= value then
			return false
		end
	end
	for i1 in List1 do
		if List[i1] == nil then
			return false
		end
	end
	return true
end

return function(p1)
	-- upvalues: FALLBACK (copy), TemplateLocaleModule (copy), Frozen (copy)
	local Bundle = p1.bundle
	local BundleId = if Bundle then Bundle.bundleId else ""
	local Templates = if Bundle then Bundle.templates else {}
	local Disk = p1.disk
	local Codec = p1.codec
	local ReportFunction = p1.report
	local t = {}
	local Tbl = {}
	local Tbl1 = {}
	local t1 = {}
	local t2 = {}
	local Tbl2 = {}
	local Tbl3 = {}
	local Flag = nil
	local t3 = {}
	local t4 = {}
	local v1 = nil
	local TemplateLocale = FALLBACK
	local User = nil
	local Flag1 = false
	local Tbl4 = {}
	local Tbl5 = {}
	local Numbers = {}
	local Tbl6 = {}
	local Tbl7 = {}
	local Tbl8 = {}
	local Tbl9 = {}
	local Tbl10 = {}
	local Flag2 = false
	local Tbl11 = {}
	local Flag3 = false
	local Count = 0
	local Tbl12 = {}
	
	local function currentLocale()
		-- upvalues: p1 (copy), v1 (ref), TemplateLocale (ref), FALLBACK (upval), TemplateLocaleModule (upval), Tbl2 (copy), Tbl3 (copy), Tbl (copy), Tbl1 (copy), t (copy)
		local LocaleIdResult = p1.localeId()
		
		if LocaleIdResult ~= v1 then
			local IsTemplateLocaleMatch = TemplateLocale == FALLBACK
			v1 = LocaleIdResult
			TemplateLocale = TemplateLocaleModule.toTemplateLocale(LocaleIdResult)
			
			if IsTemplateLocaleMatch ~= (TemplateLocale == FALLBACK) then
				table.clear(Tbl2)
				table.clear(Tbl3)
				table.clear(Tbl)
				
				for i in Tbl1 do
					t[i] = nil
				end
				table.clear(Tbl1)
			end
		end
		return TemplateLocale
	end
	
	local function _(): boolean
		-- upvalues: Bundle (copy), currentLocale (copy), FALLBACK (upval)
		return Bundle ~= nil and currentLocale() == FALLBACK
	end
	
	local _ = function(p2): boolean
		-- upvalues: Bundle (copy), currentLocale (copy), FALLBACK (upval), Templates (copy)
		return Bundle ~= nil and currentLocale() == FALLBACK and Templates[p2] ~= nil
	end
	
	local _ = function(): boolean
		-- upvalues: Disk (copy), User (ref), Flag1 (ref)
		return Disk ~= nil and (User ~= nil and not Flag1)
	end
	
	local _ = function(p2, p3)
		-- upvalues: Flag1 (ref), Tbl11 (copy), Tbl12 (copy), ReportFunction (copy)
		Flag1 = true
		table.clear(Tbl11)
		table.clear(Tbl12)
		ReportFunction(p2, p3)
	end
	
	local Callback = nil
	
	local _ = function(Key, Enabled)
		-- upvalues: Tbl12 (copy), Flag3 (ref), Count (ref), p1 (copy), Callback (ref)
		if Tbl12[Key] == nil or Enabled ~= false then
			Tbl12[Key] = Enabled
		end
		if not Flag3 then
			Flag3 = true
			local Count1 = Count
			p1.defer(function()
				-- upvalues: Callback (upval), Count1 (copy)
				Callback(Count1)
			end)
		end
	end
	
	local function read(Text: string)
		-- upvalues: Disk (copy), User (ref), Flag1 (ref), Tbl11 (copy), Tbl12 (copy), ReportFunction (copy), Flag3 (ref), Count (ref), p1 (copy), Callback (ref)
		if Disk == nil or (Disk == nil or (User == nil or Flag1)) then
			return nil
		end
		local Success, Result, Result3 = pcall(Disk.get, Text)
		
		if not Success then
			local Text1: string = `{Text}: {tostring(Result)}`
			Flag1 = true
			table.clear(Tbl11)
			table.clear(Tbl12)
			ReportFunction("read", Text1)
			
			return nil
		end
		if Result == nil or Result == "" then
			return nil
		end
		if Result3 then
			if Tbl12[Text] == nil or Result ~= false then
				Tbl12[Text] = Result
			end
			if not Flag3 then
				Flag3 = true
				local Count1 = Count
				p1.defer(function()
					-- upvalues: Callback (upval), Count1 (copy)
					Callback(Count1)
				end)
			end
			if string.sub(Text, 1, 2) == "t/" then
				local Text2: string = `r/{string.sub(Text, 3)}`
				
				if Tbl12[Text2] == nil then
					Tbl12[Text2] = false
				end
				if not Flag3 then
					Flag3 = true
					local Count2 = Count
					p1.defer(function()
						-- upvalues: Callback (upval), Count2 (copy)
						Callback(Count2)
					end)
				end
			end
		end
		return Result
	end
	
	local _ = function(Key)
		-- upvalues: Tbl4 (copy), Disk (copy), User (ref), Flag1 (ref), read (copy), Tbl6 (copy)
		local Entry = Tbl4[Key]
		
		if Entry ~= nil then
			return if Entry == false then nil else Entry
		elseif Disk ~= nil and (User ~= nil and not Flag1) then
			local ReadResult = read(`t/{Key}`)
			Tbl4[Key] = ReadResult or false
			Tbl6[Key] = ReadResult ~= nil
			
			return ReadResult
		else
			return nil
		end
	end
	
	local function storedSurface(Key)
		-- upvalues: Tbl5 (copy), Disk (copy), User (ref), Flag1 (ref), read (copy), BundleId (copy)
		local Entry = Tbl5[Key]
		
		if Entry ~= nil then
			return Entry
		end
		if Disk == nil or (User == nil or Flag1) then
			return nil
		end
		local Number: number? = tonumber((read(`m/{Key}/n`)))
		local config = {
			isCountRecovered = false,
			entries = {},
			free = {},
			staleIds = {},
			count = Number or 0
		}
		local Count = 0
		while true do
			Count += 1
			if Number ~= nil and Number < Count then break end
			local ReadResult: string = read(`m/{Key}/{Count}`)
			
			if Number == nil then
				if ReadResult == nil then break end
				config.count = Count
				config.isCountRecovered = true
			end
			local T = if ReadResult == nil then {} else string.split(ReadResult, "\t")
			
			if #T == 3 and T[3] == BundleId and config.entries[T[1]] == nil then
				config.entries[T[1]] = { slot = Count, templateId = T[2] }
			else
				table.insert(config.free, Count)
				
				if #T == 3 then
					config.staleIds[Count] = T[2]
				end
			end
		end
		Tbl5[Key] = config
		
		return config
	end
	
	local _ = function(Key)
		-- upvalues: Tbl6 (copy), Tbl4 (copy), Disk (copy), User (ref), Flag1 (ref), read (copy)
		local Entry = Tbl6[Key]
		
		if Entry ~= nil then
			return Entry
		end
		local Entry1 = Tbl4[Key]
		local Entry11 = nil
		
		if Entry1 == nil then
			if Disk ~= nil and (User ~= nil and not Flag1) then
				local ReadResult = read(`t/{Key}`)
				Tbl4[Key] = ReadResult or false
				Tbl6[Key] = ReadResult ~= nil
				Entry11 = ReadResult
			else
				Entry11 = nil
			end
		else
			Entry11 = if Entry1 == false then nil else Entry1
		end
		return Entry11 ~= nil
	end
	
	local _ = function(Key)
		-- upvalues: Numbers (copy), read (copy), Tbl6 (copy), Tbl4 (copy), Disk (copy), User (ref), Flag1 (ref)
		local Number = Numbers[Key]
		
		if Number ~= nil then
			return if Number == false then nil else Number
		end
		local Number1: number? = tonumber((read(`r/{Key}`)))
		
		if Number1 == nil then
			local Entry = Tbl6[Key]
			local Entry1 = nil
			
			if Entry == nil then
				local Entry2 = Tbl4[Key]
				local Entry21 = nil
				
				if Entry2 == nil then
					if Disk ~= nil and (User ~= nil and not Flag1) then
						local ReadResult = read(`t/{Key}`)
						Tbl4[Key] = ReadResult or false
						Tbl6[Key] = ReadResult ~= nil
						Entry21 = ReadResult
					else
						Entry21 = nil
					end
				else
					Entry21 = if Entry2 == false then nil else Entry2
				end
				Entry1 = Entry21 ~= nil
			else
				Entry1 = Entry
			end
			if Entry1 then
				Numbers[Key] = false
				
				return nil
			end
			Number1 = 0
		end
		Numbers[Key] = Number1
		
		return Number1
	end
	
	local function storedLiteral(Key, MapKey)
		-- upvalues: Tbl7 (copy), Disk (copy), User (ref), Flag1 (ref), read (copy)
		local Entry = Tbl7[Key]
		
		if Entry == nil then
			Entry = {}
			Tbl7[Key] = Entry
		end
		local Entry1 = Entry[MapKey]
		
		if Entry1 ~= nil then
			return if Entry1 == false then nil else Entry1
		elseif Disk ~= nil and (User ~= nil and not Flag1) then
			local ReadResult = read(`l/{Key}/{MapKey}`)
			Entry[MapKey] = ReadResult or false
			
			return ReadResult
		else
			return nil
		end
	end
	
	local function bundledLiteralsNow()
		-- upvalues: Bundle (copy), currentLocale (copy), FALLBACK (upval), Flag (ref), ReportFunction (copy)
		if Bundle == nil or currentLocale() ~= FALLBACK or Bundle == nil then
			return nil
		end
		local Flag1: boolean = Flag
		
		if Flag1 ~= nil then
			return if Flag1 == false then nil else Flag1
		end
		local Success, Result = pcall(Bundle.literals)
		
		if Success and type(Result) == "table" then
			Flag = Result
			
			return Result
		else
			ReportFunction("decode", `bundled literals did not load: {tostring(Result)}`)
			Flag = false
			
			return nil
		end
	end
	
	local _ = function(Key)
		-- upvalues: Tbl3 (copy), Tbl2 (copy)
		local Entry = Tbl3[Key]
		
		if Entry == nil then return end
		for i in Entry do
			Tbl2[i] = nil
		end
		Tbl3[Key] = nil
	end
	
	local Callback1 = nil
	
	local _ = function(Key, p2, p3)
		-- upvalues: t (copy), Tbl1 (copy), ReportFunction (copy)
		local Success, Result = pcall(p3)
		
		if Success and type(Result) == "table" then
			t[Key] = Result
			Tbl1[Key] = p2 == "bundled" or nil
			
			return Result
		else
			ReportFunction("decode", `{p2} template {Key} did not decode: {tostring(Result)}`)
			
			return nil
		end
	end
	
	local function hasBody(Key): boolean
		-- upvalues: t (copy), Tbl (copy), Bundle (copy), currentLocale (copy), FALLBACK (upval), Templates (copy), Codec (copy), Tbl1 (copy), ReportFunction (copy), Tbl3 (copy), Tbl2 (copy), Callback1 (ref)
		if t[Key] ~= nil then
			return true
		end
		if Tbl[Key] then
			return false
		end
		local IsCurrentLocaleResultMatch: boolean = Bundle ~= nil and currentLocale() == FALLBACK
		local Template = if IsCurrentLocaleResultMatch then Templates[Key] else nil
		
		if Template == nil then
			return Callback1(Key) ~= nil
		end
		local Success, Result = pcall(function()
			-- upvalues: Codec (upval), Template (copy)
			return Codec.decodeBundled(Template())
		end)
		local v2 = nil
		
		if Success and type(Result) == "table" then
			t[Key] = Result
			Tbl1[Key] = true
			v2 = Result
		else
			ReportFunction("decode", `bundled template {Key} did not decode: {tostring(Result)}`)
			v2 = nil
		end
		if v2 ~= nil then
			return true
		end
		Tbl[Key] = true
		local Entry = Tbl3[Key]
		
		if Entry ~= nil then
			for i in Entry do
				Tbl2[i] = nil
			end
			Tbl3[Key] = nil
		end
		return false
	end
	
	Callback1 = function(Key)
		-- upvalues: currentLocale (copy), t (copy), Tbl (copy), Tbl4 (copy), Disk (copy), User (ref), Flag1 (ref), read (copy), Tbl6 (copy), Codec (copy), Tbl1 (copy), ReportFunction (copy), Tbl12 (copy), Bundle (copy), FALLBACK (upval), Templates (copy), Tbl3 (copy), Tbl2 (copy)
		currentLocale()
		local Entry = t[Key]
		
		if Entry ~= nil or Tbl[Key] then
			return Entry
		end
		local Entry1 = Tbl4[Key]
		local Entry2 = nil
		
		if Entry1 == nil then
			if Disk ~= nil and (User ~= nil and not Flag1) then
				local ReadResult = read(`t/{Key}`)
				Tbl4[Key] = ReadResult or false
				Tbl6[Key] = ReadResult ~= nil
				Entry2 = ReadResult
			else
				Entry2 = nil
			end
		else
			Entry2 = if Entry1 == false then nil else Entry1
		end
		if Entry2 ~= nil then
			local Success, Result = pcall(function()
				-- upvalues: Codec (upval), Entry2 (copy)
				return Codec.decode(Entry2)
			end)
			
			if Success and type(Result) == "table" then
				t[Key] = Result
				Tbl1[Key] = nil
				Entry = Result
			else
				ReportFunction("decode", `stored template {Key} did not decode: {tostring(Result)}`)
				Entry = nil
			end
			Tbl4[Key] = nil
			
			if Entry == nil then
				Tbl6[Key] = false
				Tbl12[`t/{Key}`] = nil
				Tbl12[`r/{Key}`] = nil
			end
		end
		local IsCurrentLocaleResultMatch: boolean = Bundle ~= nil and currentLocale() == FALLBACK
		local Template = if IsCurrentLocaleResultMatch then Templates[Key] else nil
		
		if Entry == nil and Template ~= nil then
			local Success1, Result1 = pcall(function()
				-- upvalues: Codec (upval), Template (copy)
				return Codec.decodeBundled(Template())
			end)
			
			if Success1 and type(Result1) == "table" then
				t[Key] = Result1
				Tbl1[Key] = true
				Entry = Result1
			else
				ReportFunction("decode", `bundled template {Key} did not decode: {tostring(Result1)}`)
				Entry = nil
			end
		end
		if Entry == nil then
			Tbl[Key] = true
			local Entry3 = Tbl3[Key]
			
			if Entry3 == nil then
				return Entry
			end
			for i in Entry3 do
				Tbl2[i] = nil
			end
			Tbl3[Key] = nil
		end
		return Entry
	end
	
	local function getMapping(Key)
		-- upvalues: currentLocale (copy), Tbl2 (copy), hasBody (copy), Tbl3 (copy), t1 (copy), storedSurface (copy), Bundle (copy), FALLBACK (upval), Frozen (upval)
		currentLocale()
		local Entry = Tbl2[Key]
		
		if Entry ~= nil then
			return Entry
		end
		local Keys = {}
		local Flag = true
		
		local function _(Key1, Key2)
			-- upvalues: Keys (copy), hasBody (upval), Flag (ref), Tbl3 (upval), Key (copy)
			if Keys[Key1] ~= nil then return end
			if hasBody(Key2) then
				Keys[Key1] = Key2
				Flag = false
			end
			local Entry = Tbl3[Key2]
			
			if Entry == nil then
				Entry = {}
				Tbl3[Key2] = Entry
			end
			Entry[Key] = true
		end
		
		local Entry1 = t1[Key] or {}
		for i, value in Entry1 do
			if Keys[i] == nil then
				if hasBody(value) then
					Keys[i] = value
					Flag = false
				end
				local Entry2 = Tbl3[value]
				
				if Entry2 == nil then
					Entry2 = {}
					Tbl3[value] = Entry2
				end
				Entry2[Key] = true
			end
		end
		local StoredSurfaceResult = storedSurface(Key)
		
		if StoredSurfaceResult ~= nil then
			for i1, entry in StoredSurfaceResult.entries do
				local TemplateId = entry.templateId
				
				if Keys[i1] == nil then
					if hasBody(TemplateId) then
						Keys[i1] = TemplateId
						Flag = false
					end
					local Entry3 = Tbl3[TemplateId]
					
					if Entry3 == nil then
						Entry3 = {}
						Tbl3[TemplateId] = Entry3
					end
					Entry3[Key] = true
				end
			end
		end
		local IsCurrentLocaleResultMatch: boolean = Bundle ~= nil and currentLocale() == FALLBACK
		local Mapping = (if IsCurrentLocaleResultMatch and Bundle ~= nil then Bundle.mappings[Key] else nil) or Frozen
		for i2, value1 in Mapping do
			if Keys[i2] == nil then
				if hasBody(value1) then
					Keys[i2] = value1
					Flag = false
				end
				local Entry4 = Tbl3[value1]
				
				if Entry4 == nil then
					Entry4 = {}
					Tbl3[value1] = Entry4
				end
				Entry4[Key] = true
			end
		end
		local Frozen1 = Frozen
		
		if not Flag then
			table.freeze(Keys)
			Frozen1 = Keys
		end
		Tbl2[Key] = Frozen1
		
		return Frozen1
	end
	
	local function nextRenewal(Disk)
		-- upvalues: Tbl12 (copy), Flag1 (ref), Tbl11 (copy), ReportFunction (copy)
		local Key = nil
		local Value = nil
		local Result = nil
		while true do
			Key, Value = next(Tbl12)
			if Key == nil then
				return nil
			end
			Tbl12[Key] = nil
			
			if Value ~= false then
				return { key = Key, value = Value }
			end
			local Success
			Success, Result = pcall(Disk.get, Key)
			
			if not Success then
				local Text: string = `{Key}: {tostring(Result)}`
				Flag1 = true
				table.clear(Tbl11)
				table.clear(Tbl12)
				ReportFunction("read", Text)
				
				return nil
			elseif Result ~= nil and Result ~= "" then
				return { key = Key, value = Result }
			end
			continue
		end
	end
	
	Callback = function(Count1)
		-- upvalues: Disk (copy), Count (ref), User (ref), Flag1 (ref), Tbl11 (copy), nextRenewal (copy), Flag3 (ref), Tbl12 (copy), ReportFunction (copy), p1 (copy), Callback (ref)
		if Count1 ~= Count or Disk == nil or (Disk == nil or (User == nil or Flag1)) then return end
		local Removed = table.remove(Tbl11, 1) or nextRenewal(Disk)
		
		if Removed == nil or (Disk == nil or (User == nil or Flag1)) then
			Flag3 = false
			
			return
		end
		local Value = Removed.value
		local Success, Result = pcall(function()
			-- upvalues: Value (copy), Disk (copy), Removed (copy)
			if Value == nil then
				Disk.remove(Removed.key)
				
				return
			else
				Disk.set(Removed.key, Value)
			end
		end)
		
		if not Success then
			Flag3 = false
			local Text: string = `{Removed.key}: {tostring(Result)}`
			Flag1 = true
			table.clear(Tbl11)
			table.clear(Tbl12)
			ReportFunction("write", Text)
			
			return
		elseif Tbl11[1] == nil and next(Tbl12) == nil then
			Flag3 = false
			
			return
		else
			p1.defer(function()
				-- upvalues: Callback (upval), Count1 (copy)
				Callback(Count1)
			end)
		end
	end
	
	local function save()
		-- upvalues: Flag2 (ref), Disk (copy), User (ref), Flag1 (ref), Tbl8 (copy), Tbl9 (copy), Tbl10 (copy), ReportFunction (copy), Tbl12 (copy), storedSurface (copy), Tbl5 (copy), Bundle (copy), currentLocale (copy), FALLBACK (upval), Templates (copy), Tbl6 (copy), Tbl4 (copy), read (copy), t (copy), Codec (copy), Numbers (copy), t1 (copy), BundleId (copy), t2 (copy), storedLiteral (copy), Tbl7 (copy), p1 (copy), save (copy), Tbl11 (copy), Flag3 (ref), Callback (ref), Count (ref)
		Flag2 = false
		
		if Disk == nil or (Disk == nil or (User == nil or Flag1)) then
			table.clear(Tbl8)
			table.clear(Tbl9)
			table.clear(Tbl10)
			
			return
		end
		local list = { {}, {}, {}, {} }
		local t5 = {}
		local t6 = {}
		local t7 = {}
		local t8 = {}
		
		local function _(p2, p3): boolean
			-- upvalues: Disk (copy), ReportFunction (upval)
			if Disk.maxKeyLength < #p2 or Disk.maxValueBytes < #p3 then
				ReportFunction("write", `over the engine's limit, not stored: {p33}`)
				
				return false
			else
				return true
			end
		end
		
		local _ = function(p2, Key, Value): boolean
			-- upvalues: Disk (copy), ReportFunction (upval), list (copy), Tbl12 (upval)
			if Value ~= nil then
				local Flag = nil
				if Disk.maxKeyLength < #Key or Disk.maxValueBytes < #Value then
					ReportFunction("write", `over the engine's limit, not stored: {Key}`)
					Flag = false
				else
					Flag = true
				end
				if not Flag then
					return false
				end
			end
			table.insert(list[p2], { key = Key, value = Value })
			Tbl12[Key] = nil
			
			return true
		end
		
		local function addReference(Key)
			-- upvalues: t5 (copy)
			t5[Key] = (t5[Key] or 0) + 1
		end
		
		local _ = function(Key)
			-- upvalues: t6 (copy)
			t6[Key] = (t6[Key] or 0) + 1
		end
		
		for i in Tbl8 do
			storedSurface(i)
		end
		local t9 = {}
		
		for _, value in Tbl5 do
			for _, entry in value.entries do
				t9[entry.templateId] = true
			end
			for _, staleId in value.staleIds do
				t9[staleId] = true
			end
		end
		local function ensureBody(Key, p2): boolean
			-- upvalues: Bundle (upval), currentLocale (upval), FALLBACK (upval), Templates (upval), t7 (copy), Tbl6 (upval), Tbl4 (upval), Disk (upval), User (upval), Flag1 (upval), read (upval), t (upval), Codec (upval), ReportFunction (upval), Disk (copy), t9 (copy), Numbers (upval), list (copy), Tbl12 (upval)
			if (Bundle == nil or currentLocale() ~= FALLBACK or Templates[Key] == nil) and t7[Key] == nil then
				local Entry = Tbl6[Key]
				local Entry1 = nil
				
				if Entry == nil then
					local Entry2 = Tbl4[Key]
					local Entry21 = nil
					
					if Entry2 == nil then
						if Disk ~= nil and (User ~= nil and not Flag1) then
							local ReadResult = read(`t/{Key}`)
							Tbl4[Key] = ReadResult or false
							Tbl6[Key] = ReadResult ~= nil
							Entry21 = ReadResult
						else
							Entry21 = nil
						end
					else
						Entry21 = if Entry2 == false then nil else Entry2
					end
					Entry1 = Entry21 ~= nil
				else
					Entry1 = Entry
				end
				if not Entry1 then
					local Entry3 = t[Key]
					
					if Entry3 == nil then
						return false
					end
					local Success, Result = pcall(Codec.encode, Entry3)
					
					if not Success or type(Result) ~= "string" then
						ReportFunction("write", `template {Key} did not encode: {tostring(Result)}`)
						
						return false
					end
					local Text: string = `t/{Key}`
					local Flag = nil
					
					if Disk.maxKeyLength < #Text or Disk.maxValueBytes < #Result then
						ReportFunction("write", `over the engine's limit, not stored: {Text}`)
						Flag = false
					else
						Flag = true
					end
					if not Flag then
						return false
					end
					t7[Key] = Result
					repeat
						if (p2 or t9[Key] == true) and Numbers[Key] == nil then
							Numbers[Key] = tonumber((read(`r/{Key}`))) or false
							break
						end
						local Number = Numbers[Key]
						
						if Number ~= nil and (Number ~= false or true) then break end
						local Number1: number? = tonumber((read(`r/{Key}`)))
						
						if Number1 == nil then
							local Entry4 = Tbl6[Key]
							local Entry31 = nil
							
							if Entry4 == nil then
								local Entry5 = Tbl4[Key]
								local Entry41 = nil
								
								if Entry5 == nil then
									if Disk ~= nil and (User ~= nil and not Flag1) then
										local ReadResult = read(`t/{Key}`)
										Tbl4[Key] = ReadResult or false
										Tbl6[Key] = ReadResult ~= nil
										Entry41 = ReadResult
									else
										Entry41 = nil
									end
								else
									Entry41 = if Entry5 == false then nil else Entry5
								end
								Entry31 = Entry41 ~= nil
							else
								Entry31 = Entry4
							end
							if Entry31 then
								Numbers[Key] = false
								break
							end
							Number1 = 0
						end
						Numbers[Key] = Number1
					until true
					Tbl6[Key] = true
					local Text1: string = `t/{Key}`
					repeat
						if Result ~= nil then
							local Flag1 = nil
							if Disk.maxKeyLength < #Text1 or Disk.maxValueBytes < #Result then
								ReportFunction("write", `over the engine's limit, not stored: {Text1}`)
								Flag1 = false
							else
								Flag1 = true
							end
							if not Flag1 then break end
						end
						table.insert(list[1], { key = Text1, value = Result })
						Tbl12[Text1] = nil
					until true
					return true
				end
			end
			return true
		end
		local Count1 = nil
		local StoredSurfaceResult = nil
		local StaleId = nil
		
		for i1, value1 in Tbl8 do
			StoredSurfaceResult = storedSurface(i1)
			local Entry = t1[i1] or {}
			
			if StoredSurfaceResult ~= nil then
				if Tbl9[i1] then
					for entry1 in StoredSurfaceResult.entries do
						if Entry[entry1] == nil then
							value1[entry1] = true
						end
					end
				end
				repeat
					if not StoredSurfaceResult.isCountRecovered then break end
					StoredSurfaceResult.isCountRecovered = false
					local Text: string = `m/{i1}/n`
					local Text1 = tostring(StoredSurfaceResult.count)
					
					if Text1 ~= nil then
						local Flag = nil
						if Disk.maxKeyLength < #Text or Disk.maxValueBytes < #Text1 then
							ReportFunction("write", `over the engine's limit, not stored: {Text}`)
							Flag = false
						else
							Flag = true
						end
						if not Flag then break end
					end
					table.insert(list[2], { key = Text, value = Text1 })
					Tbl12[Text] = nil
				until true
				for i2 in value1 do
					local Entry1 = Entry[i2]
					local Entry2 = StoredSurfaceResult.entries[i2]
					local TemplateId = if Entry2 == nil then nil else Entry2.templateId
					
					if Entry1 ~= TemplateId then
						if Entry1 == nil or ensureBody(Entry1, false) then
							if Entry1 == nil then
								if Entry2 ~= nil then
									t8[`m/{i1}/{Entry2.slot}`] = Entry2.slot < StoredSurfaceResult.count
									table.insert(StoredSurfaceResult.free, Entry2.slot)
									StoredSurfaceResult.entries[i2] = nil
								else
									continue
								end
							else
								local Removed = if Entry2 == nil then table.remove(StoredSurfaceResult.free, 1) else Entry2.slot
								repeat
									if Removed ~= nil then
										Count1 = Removed
										StaleId = StoredSurfaceResult.staleIds[Count1]
										
										if StaleId == nil then break end
										StoredSurfaceResult.staleIds[Count1] = nil
										t6[StaleId] = (t6[StaleId] or 0) + 1
										break
									end
									StoredSurfaceResult.count += 1
									Count1 = StoredSurfaceResult.count
									StoredSurfaceResult.isCountRecovered = false
									local Text: string = `m/{i1}/n`
									local Text2 = tostring(StoredSurfaceResult.count)
									
									if Text2 ~= nil then
										local Flag = nil
										if Disk.maxKeyLength < #Text or Disk.maxValueBytes < #Text2 then
											ReportFunction("write", `over the engine's limit, not stored: {Text}`)
											Flag = false
										else
											Flag = true
										end
										if not Flag then break end
									end
									table.insert(list[2], { key = Text, value = Text2 })
									Tbl12[Text] = nil
								until true
								t8[`m/{i1}/{Count1}`] = nil
								local Text3: string = `m/{i1}/{Count1}`
								local Text4: string = `{i2}\t{Entry1}\t{BundleId}`
								repeat
									if Text4 ~= nil then
										local Flag = nil
										if Disk.maxKeyLength < #Text3 or Disk.maxValueBytes < #Text4 then
											ReportFunction("write", `over the engine's limit, not stored: {Text3}`)
											Flag = false
										else
											Flag = true
										end
										if not Flag then break end
									end
									table.insert(list[2], { key = Text3, value = Text4 })
									Tbl12[Text3] = nil
								until true
								StoredSurfaceResult.entries[i2] = { slot = Count1, templateId = Entry1 }
								t5[Entry1] = (t5[Entry1] or 0) + 1
							end
							if TemplateId ~= nil then
								t6[TemplateId] = (t6[TemplateId] or 0) + 1
							end
						end
					elseif Entry1 ~= nil then
						ensureBody(Entry1, true)
					end
				end
			end
		end
		local Count2 = 32
		
		for i3, value2 in Tbl10 do
			local Entry = t2[i3] or {}
			for i4 in value2 do
				if Count2 == 0 then break end
				Count2 -= 1
				value2[i4] = nil
				addReference = Entry[i4]
				
				if addReference ~= "" then
					if addReference ~= nil and storedLiteral(i3, i4) ~= addReference then
						local Text: string = `l/{i3}/{i4}`
						local Flag4 = nil
						
						if addReference ~= nil then
							local Flag5 = nil
							if Disk.maxKeyLength < #Text or Disk.maxValueBytes < #addReference then
								ReportFunction("write", `over the engine's limit, not stored: {Text}`)
								Flag5 = false
							else
								Flag5 = true
							end
							if not Flag5 then
								Flag4 = false
								if Flag4 then
									Tbl7[i3][i4] = addReference
								end
								continue
							end
						end
						table.insert(list[2], { key = Text, value = addReference })
						Tbl12[Text] = nil
						Flag4 = true
					end
				elseif storedLiteral(i3, i4) ~= nil then
					local Text: string = `l/{i3}/{i4}`
					table.insert(list[2], { value = nil, key = Text })
					Tbl12[Text] = nil
					Tbl7[i3][i4] = false
				end
			end
		end
		for Key, value3 in t8 do
			local Value = if value3 then "-" else nil
			
			if Value ~= nil then
				local Flag = nil
				if Disk.maxKeyLength < #Key or Disk.maxValueBytes < #Value then
					ReportFunction("write", `over the engine's limit, not stored: {Key}`)
					Flag = false
				else
					Flag = true
				end
				if not Flag then
					continue
				end
			end
			table.insert(list[3], { key = Key, value = Value })
			Tbl12[Key] = nil
		end
		local t10 = {}
		
		for i5 in t5 do
			t10[i5] = true
		end
		for i6 in t6 do
			t10[i6] = true
		end
		for i7 in t10 do
			local Number = Numbers[i7]
			local v3 = nil
			
			if Number == nil then
				local Number1: number? = tonumber((read(`r/{i7}`)))
				
				if Number1 == nil then
					local Entry = Tbl6[i7]
					local HasReadResult = nil
					
					if Entry == nil then
						local Entry2 = Tbl4[i7]
						local ReadResult1 = nil
						
						if Entry2 == nil then
							if Disk ~= nil and (User ~= nil and not Flag1) then
								local ReadResult = read(`t/{i7}`)
								Tbl4[i7] = ReadResult or false
								Tbl6[i7] = ReadResult ~= nil
								ReadResult1 = ReadResult
							else
								ReadResult1 = nil
							end
						else
							ReadResult1 = if Entry2 == false then nil else Entry2
						end
						HasReadResult = ReadResult1 ~= nil
					else
						HasReadResult = Entry
					end
					if HasReadResult then
						Numbers[i7] = false
						v3 = nil
					else
						Number1 = 0
					end
				end
				Numbers[i7] = Number1
				v3 = Number1
			else
				v3 = if Number == false then nil else Number
			end
			if v3 ~= nil then
				local Entry = t5[i7] or 0
				local Entry3 = t6[i7] or 0
				local NewEntry = v3 + Entry
				local Largest = math.max(NewEntry - Entry3, 0)
				
				if Entry > 0 then
					local Text: string = `r/{i7}`
					local Text5 = tostring(NewEntry)
					
					if Text5 ~= nil then
						local Flag = nil
						if Disk.maxKeyLength < #Text or Disk.maxValueBytes < #Text5 then
							ReportFunction("write", `over the engine's limit, not stored: {Text}`)
							Flag = false
						else
							Flag = true
						end
						if Flag then
							table.insert(list[1], { key = Text, value = Text5 })
							Tbl12[Text] = nil
						end
					end
				end
				if Entry3 > 0 and Largest > 0 then
					local Text: string = `r/{i7}`
					local Text6 = tostring(Largest)
					
					if Text6 ~= nil then
						local Flag = nil
						if Disk.maxKeyLength < #Text or Disk.maxValueBytes < #Text6 then
							ReportFunction("write", `over the engine's limit, not stored: {Text}`)
							Flag = false
						else
							Flag = true
						end
						if not Flag then
							Numbers[i7] = Largest
						end
					end
					table.insert(list[3], { key = Text, value = Text6 })
					Tbl12[Text] = nil
				elseif Entry3 > 0 then
					local Text: string = `r/{i7}`
					table.insert(list[4], { value = nil, key = Text })
					Tbl12[Text] = nil
					local Text7: string = `t/{i7}`
					table.insert(list[4], { value = nil, key = Text7 })
					Tbl12[Text7] = nil
					Tbl4[i7] = false
					Tbl6[i7] = false
				end
			end
		end
		table.clear(Tbl8)
		table.clear(Tbl9)
		
		for i8, value4 in Tbl10 do
			if next(value4) == nil then
				Tbl10[i8] = nil
			end
		end
		if next(Tbl10) ~= nil then
			Flag2 = true
			p1.defer(save)
		end
		for _, value5 in list do
			for _, value6 in value5 do
				table.insert(Tbl11, value6)
			end
		end
		if not Flag3 and Tbl11[1] ~= nil then
			Flag3 = true
			Callback(Count)
		end
	end
	
	local _ = function()
		-- upvalues: Flag2 (ref), Disk (copy), User (ref), Flag1 (ref), p1 (copy), save (copy)
		if not Flag2 and (Disk ~= nil and (User ~= nil and not Flag1)) then
			Flag2 = true
			p1.defer(save)
		end
	end
	
	return table.freeze({
		getTemplate = Callback1,
		getMapping = getMapping,
		resolveTranslation = function(p2, Key)
			-- upvalues: currentLocale (copy), t2 (copy), storedLiteral (copy), bundledLiteralsNow (copy), t5 (copy), t6 (copy)
			local MapKey = p2.map_key
			
			if type(MapKey) ~= "string" then
				return nil
			end
			local CurrentLocaleResult = currentLocale()
			local Entry = t2[CurrentLocaleResult]
			local Entry1 = if Entry == nil then nil else Entry[MapKey]
			
			if Entry1 == nil then
				Entry1 = storedLiteral(CurrentLocaleResult, MapKey)
			end
			if Entry1 == nil then
				local BundledLiteralsNowResult = bundledLiteralsNow()
				Entry1 = if BundledLiteralsNowResult == nil then nil else BundledLiteralsNowResult[MapKey]
			end
			local Entry2 = t5[CurrentLocaleResult]
			local Entry21 = t6[CurrentLocaleResult]
			
			if Entry2 == nil or Entry21 == nil then
				Entry2 = {}
				Entry21 = {}
				t5[CurrentLocaleResult] = Entry2
				t6[CurrentLocaleResult] = Entry21
			end
			Entry2[MapKey] = Entry1 ~= nil and Entry1
			local Entry3 = Entry21[MapKey]
			
			if Entry3 == nil then
				Entry21[MapKey] = { [Key] = true }
				
				return Entry1
			else
				Entry3[Key] = true
				
				return Entry1
			end
		end,
		applyLive = function(p2)
			-- upvalues: Tbl2 (copy), Tbl3 (copy), t (copy), Tbl1 (copy), Tbl (copy), t1 (copy), Tbl8 (copy), Tbl9 (copy), getMapping (copy), t2 (copy), Tbl10 (copy), t5 (copy), t6 (copy), Flag2 (ref), Disk (copy), User (ref), Flag1 (ref), p1 (copy), save (copy)
			local SurfaceKey = p2.surfaceKey
			local t11 = {}
			
			local function _(Key)
				-- upvalues: Tbl2 (upval), t11 (copy)
				local Entry = Tbl2[Key]
				
				if Entry ~= nil and t11[Key] == nil then
					t11[Key] = Entry
				end
			end
			
			local Entry = Tbl2[SurfaceKey]
			
			if Entry ~= nil and t11[SurfaceKey] == nil then
				t11[SurfaceKey] = Entry
			end
			local Templates = p2.templates or {}
			for i, template in Templates do
				local Entry1 = Tbl3[i] or {}
				for i1 in Entry1 do
					local Entry11 = Tbl2[i1]
					
					if Entry11 ~= nil and t11[i1] == nil then
						t11[i1] = Entry11
					end
				end
				t[i] = template
				Tbl1[i] = nil
				Tbl[i] = nil
				local Entry2 = Tbl3[i]
				
				if Entry2 ~= nil then
					for i2 in Entry2 do
						Tbl2[i2] = nil
					end
					Tbl3[i] = nil
				end
			end
			local Mapping = p2.mapping
			
			if Mapping ~= nil then
				local Entry3 = t1[SurfaceKey]
				local T = if p2.isCompleteMapping or Entry3 == nil then {} else Entry3
				local Entry4 = Tbl8[SurfaceKey]
				
				if Entry4 == nil then
					Entry4 = {}
					Tbl8[SurfaceKey] = Entry4
				end
				for i3, value in Mapping do
					T[i3] = value
					Entry4[i3] = true
				end
				if p2.isCompleteMapping then
					Tbl9[SurfaceKey] = true
				end
				t1[SurfaceKey] = T
				Tbl2[SurfaceKey] = nil
			end
			local t12 = {}
			local Flag = nil
			
			for i4, value1 in t11 do
				local Mapping1 = getMapping(i4)
				
				for i5, value2 in value1 do
					if Mapping1[i5] ~= value2 then
						Flag = false
						if not Flag then
							t12[i4] = true
						end
					else
						continue
					end
				end
				Flag = true
				
				for i6 in Mapping1 do
					if value1[i6] == nil then
						Flag = false
						break
					end
				end
			end
			local Literals = p2.literals
			
			if Literals ~= nil then
				local Locale = p2.locale
				local Entry5 = t2[Locale]
				
				if Entry5 == nil then
					Entry5 = {}
					t2[Locale] = Entry5
				end
				local Entry2 = Tbl10[Locale]
				local Entry3 = t5[Locale]
				local Entry4 = t6[Locale]
				
				for i7, literal in Literals do
					if Entry5[i7] ~= literal then
						Entry5[i7] = literal
						
						if Entry2 == nil then
							Entry2 = {}
							Tbl10[Locale] = Entry2
						end
						Entry2[i7] = true
					end
					local Entry6 = if Entry3 == nil then nil else Entry3[i7]
					
					if Entry6 ~= nil and Entry6 ~= literal and Entry3 ~= nil and Entry4 ~= nil then
						Entry3[i7] = literal
						local Entry7 = Entry4[i7] or {}
						for i8 in Entry7 do
							t12[i8] = true
						end
					end
				end
			end
			if not Flag2 and (Disk ~= nil and (User ~= nil and not Flag1)) then
				Flag2 = true
				p1.defer(save)
			end
			return t12
		end,
		setUser = function(Value)
			-- upvalues: User (ref), Tbl4 (copy), Tbl6 (copy), Tbl (copy), Tbl5 (copy), Numbers (copy), Tbl7 (copy), Tbl8 (copy), Tbl9 (copy), Tbl10 (copy), Tbl11 (copy), Tbl12 (copy), Flag3 (ref), Count (ref), Tbl2 (copy), Tbl3 (copy)
			if Value ~= User then
				User = Value
				table.clear(Tbl4)
				table.clear(Tbl6)
				table.clear(Tbl)
				table.clear(Tbl5)
				table.clear(Numbers)
				table.clear(Tbl7)
				table.clear(Tbl8)
				table.clear(Tbl9)
				table.clear(Tbl10)
				table.clear(Tbl11)
				table.clear(Tbl12)
				Flag3 = false
				Count += 1
				table.clear(Tbl2)
				table.clear(Tbl3)
				
				return
			end
		end
	})
end
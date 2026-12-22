local ReadListContentModule = require(script.Parent.readListContent)
local GetSduiProtobufResponseHelpersFunction = require(script.Parent.Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers
local t = {}
local ParsePageEntriesFromResponse = nil

local function _()
	-- upvalues: GetSduiProtobufResponseHelpersFunction (copy), ParsePageEntriesFromResponse (ref), t (copy)
	local SduiProtobufResponseHelpers = GetSduiProtobufResponseHelpersFunction()
	
	if SduiProtobufResponseHelpers.parsePageEntriesFromResponse ~= ParsePageEntriesFromResponse then
		local ParsePageEntriesFromResponse1 = SduiProtobufResponseHelpers.parsePageEntriesFromResponse
		
		local function parse(p1)
			-- upvalues: ParsePageEntriesFromResponse1 (copy), t (upval)
			local v1 = ParsePageEntriesFromResponse1(p1)
			
			for _, value in v1 do
				local Surfacing = if value.identifier == nil then nil else t[value.identifier]
				
				if Surfacing ~= nil then
					value.surfacing = Surfacing
				end
			end
			return v1
		end
		
		ParsePageEntriesFromResponse = parse
		SduiProtobufResponseHelpers.parsePageEntriesFromResponse = parse
		
		return
	end
end

return function(p1, p2)
	-- upvalues: ReadListContentModule (copy), t (copy), GetSduiProtobufResponseHelpersFunction (copy), ParsePageEntriesFromResponse (ref)
	local ListContentModule, ListContentModule2 = ReadListContentModule(p1, p2)
	
	if ListContentModule == nil then
		return nil, nil
	end
	t[ListContentModule] = ListContentModule2
	
	if ListContentModule2 ~= nil then
		local SduiProtobufResponseHelpers = GetSduiProtobufResponseHelpersFunction()
		
		if SduiProtobufResponseHelpers.parsePageEntriesFromResponse == ParsePageEntriesFromResponse then
			return ListContentModule, ListContentModule2
		end
		local ParsePageEntriesFromResponseFunction = SduiProtobufResponseHelpers.parsePageEntriesFromResponse
		
		local function parse(p3)
			-- upvalues: ParsePageEntriesFromResponseFunction (copy), t (upval)
			local v1 = ParsePageEntriesFromResponseFunction(p3)
			
			for _, value in v1 do
				local Surfacing = if value.identifier == nil then nil else t[value.identifier]
				
				if Surfacing ~= nil then
					value.surfacing = Surfacing
				end
			end
			return v1
		end
		
		ParsePageEntriesFromResponse = parse
		SduiProtobufResponseHelpers.parsePageEntriesFromResponse = parse
	end
	return ListContentModule, ListContentModule2
end
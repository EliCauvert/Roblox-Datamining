local HttpService = game:GetService("HttpService")
local EncodeProtoFixtureModule = require(script.Parent.encodeProtoFixture)
local KeepListContentModule = require(script.Parent.keepListContent)
local ReadListContentModule = require(script.Parent.readListContent)

local function sameValue(Surfacing, Surfacing1): boolean
	-- upvalues: sameValue (copy)
	if type(Surfacing) ~= "table" or type(Surfacing1) ~= "table" then
		return Surfacing == Surfacing1
	end
	for i, value in Surfacing do
		if not sameValue(value, Surfacing1[i]) then
			return false
		end
	end
	for i1 in Surfacing1 do
		if Surfacing[i1] == nil then
			return false
		end
	end
	return true
end

return function(List1)
	-- upvalues: ReadListContentModule (copy), sameValue (copy), EncodeProtoFixtureModule (copy), HttpService (copy), KeepListContentModule (copy)
	local t = {}
	local t1 = {}
	local t2 = {}
	local Keys = {}
	local t3 = {}
	local t4 = {}
	local List2 = {}
	local List3 = {}
	
	local function serve(Page, Key, p1, Response)
		-- upvalues: t1 (copy), t (copy), t3 (copy), t2 (copy), Keys (copy)
		local Entry = t1[Key]
		
		if Entry == nil then
			t1[Key] = { Page }
			t[Key] = p1
			t3[Key] = Response
			
			return
		end
		table.insert(Entry, Page)
		
		if (t[Key].body ~= p1.body or t3[Key] ~= Response) and not t2[Key] then
			t2[Key] = true
			table.insert(Keys, Key)
		end
	end
	
	local List4 = {}
	
	for i in List1 do
		table.insert(List4, i)
	end
	table.sort(List4)
	
	for _, Page in List4 do
		local Fixtures = List1[Page].fixtures
		local Response = if Fixtures then Fixtures.load().response else nil
		
		if Fixtures and Response then
			if Fixtures.proto then
				local ListContentModule, ListContentModule2 = ReadListContentModule(Response)
				
				if ListContentModule ~= nil then
					local Entry = t4[ListContentModule]
					
					if Entry == nil then
						t4[ListContentModule] = {
							page = Page,
							path = Fixtures.path,
							surfacing = ListContentModule2
						}
					elseif Entry.path ~= Fixtures.path and not sameValue(Entry.surfacing, ListContentModule2) then
						table.insert(List2, `{ListContentModule}: pages {Entry.page} and {Page}`)
					end
				end
				table.insert(List3, Response)
				local EncodeProtoFixtureModuleResult, EncodeProtoFixtureModuleResult2 = EncodeProtoFixtureModule(Fixtures.proto, Response)
				serve(Page, Fixtures.path, {
					status = 200,
					body = EncodeProtoFixtureModuleResult,
					chunks = EncodeProtoFixtureModuleResult2
				}, Response)
			else
				serve(Page, Fixtures.path, { status = 200, body = Response }, Response)
			end
		end
		local LoadResult = if Fixtures then Fixtures.load() else nil
		local ServedAt = if LoadResult then LoadResult.servedAt else nil
		
		if LoadResult and ServedAt then
			for i1, value in HttpService:JSONDecode(ServedAt) do
				if type(value) == "string" then
					serve(Page, value, { status = 200, body = LoadResult[i1] }, LoadResult[i1])
				else
					local EncodeProtoFixtureModuleResult1, EncodeProtoFixtureModuleResult2_1 = EncodeProtoFixtureModule(value.proto, LoadResult[i1])
					serve(Page, value.path, {
						status = 200,
						body = EncodeProtoFixtureModuleResult1,
						chunks = EncodeProtoFixtureModuleResult2_1
					}, LoadResult[i1])
				end
			end
		end
	end
	if #Keys > 0 or #List2 > 0 then
		local List5 = {}
		
		for _, key in Keys do
			local List = t1[key]
			table.insert(List5, `{key}: pages {table.concat(List, ", ")} and {table.remove(List)}`)
		end
		local List6 = {}
		
		if #List5 > 0 then
			table.insert(List6, `Pages declare fixtures for one path with different bodies (one page owns a path): {table.concat(List5, "; ")}`)
		end
		if #List2 > 0 then
			table.insert(List6, `Pages hold different list content for one root identifier (one page owns an identifier): {table.concat(List2, "; ")}`)
		end
		error(table.concat(List6, ". "), 0)
	end
	for _, value1 in List3 do
		KeepListContentModule(value1)
	end
	return t
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local _ = require(script:FindFirstAncestor("DataHydration").Parent.HttpClient)

local function getCsrfToken(p1)
	local Headers = p1.headers
	
	if Headers == nil then
		return nil
	end
	for i, Header in Headers do
		if string.lower((tostring(i))) == "x-csrf-token" then
			return Header
		end
	end
	return nil
end

local function mergeHeaders(Headers, List) --[[ Line: 27 | Recovered 1 call inlined by the compiler ]]
	local T = {}
	
	if Headers then
		for i, Header in Headers do
			T[i] = Header
		end
	end
	for i1, Value in List do
		T[i1] = Value
	end
	return T
end

return function(p2)
	-- upvalues: getCsrfToken (copy), mergeHeaders (copy)
	return {
		request = function(p3, Callback)
			-- upvalues: p2 (copy), getCsrfToken (upval), mergeHeaders (upval)
			local Flag = false
			local RequestResult = nil
			RequestResult = p2.request(p3, function(p4, p5)
				-- upvalues: Flag (ref), Callback (copy), getCsrfToken (upval), p3 (copy), RequestResult (ref), p2 (upval), mergeHeaders (upval)
				if Flag then return end
				if not p4 or typeof(p5) ~= "table" then
					Callback(p4, p5)
					
					return
				end
				if p5.statusCode ~= 403 then
					Callback(true, p5)
					
					return
				end
				local CsrfToken = getCsrfToken(p5)
				
				if CsrfToken == nil then
					Callback(true, p5)
					
					return
				end
				local Data = { url = p3.url, method = p3.method, body = p3.body }
				local Headers = p3.headers
				local Map = { ["x-csrf-token"] = CsrfToken }
				Data.headers = mergeHeaders(Headers, Map)
				RequestResult = p2.request(Data, function(p6, p7)
					-- upvalues: Flag (upval), Callback (upval)
					if not Flag then
						Callback(p6, p7)
					end
				end)
			end)
			
			return function()
				-- upvalues: Flag (ref), RequestResult (ref)
				if Flag then return end
				Flag = true
				
				if RequestResult then
					RequestResult()
				end
			end
		end
	}
end
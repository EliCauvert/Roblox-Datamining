return function(p1)
	return {
		request = function(Tbl, Callback)
			-- upvalues: p1 (copy)
			local Flag = false
			local Callback1 = nil
			local OnMessageFunction = Tbl.onMessage
			local Flag1 = false
			local Tbl1 = Tbl
			
			if OnMessageFunction ~= nil then
				Tbl1 = table.clone(Tbl)
				
				function Tbl1.onMessage(p2)
					-- upvalues: Flag1 (ref), OnMessageFunction (copy)
					Flag1 = true
					OnMessageFunction(p2)
				end
			end
			local function send(p2, Callback: (any, any) -> (), p3)
				-- upvalues: Callback1 (ref), Flag (ref), p1 (upval)
				local Flag1 = false
				local Flag2 = false
				
				local function answer(p4, p5)
					-- upvalues: Flag1 (ref), Callback1 (upval), Flag (upval), Flag2 (ref), Callback (copy)
					Flag1 = true
					Callback1 = nil
					
					if not Flag then
						Flag2 = true
						Callback(p4, p5)
						Flag2 = false
					end
				end
				local RequestResult = nil
				
				if p3 then
					local Success, Result = pcall(p1.request, p2, answer)
					
					if Success then
						RequestResult = Result
					else
						if Flag2 then
							error(Result, 0)
						end
						if not Flag1 then
							local config = { httpError = nil, message = tostring(Result) }
							Flag1 = true
							Callback1 = nil
							
							if not Flag then
								Flag2 = true
								Callback(false, config)
								Flag2 = false
							end
						end
						return
					end
				else
					RequestResult = p1.request(p2, answer)
				end
				if not Flag1 then
					Callback1 = RequestResult
				end
			end
			
			local function v4(p2, p3)
				-- upvalues: Tbl (copy), Flag1 (ref), Callback (copy), send (copy)
				local XCsrfToken = if p2 and Tbl.method ~= "GET" and p3.statusCode == 403 then p3.headers and p3.headers["x-csrf-token"] else nil
				
				if XCsrfToken == nil or Flag1 then
					Callback(p2, p3)
					
					return
				else
					local Copy = if Tbl.headers then table.clone(Tbl.headers) else {}
					Copy["x-csrf-token"] = XCsrfToken
					local Copy1 = table.clone(Tbl)
					Copy1.headers = Copy
					send(Copy1, Callback, true)
				end
			end
			
			local Flag2 = false
			local Flag3 = false
			local RequestResult = p1.request(Tbl1, function(p2, p3)
				-- upvalues: Flag2 (ref), Callback1 (ref), Flag (ref), Flag3 (ref), v4 (copy)
				Flag2 = true
				Callback1 = nil
				
				if not Flag then
					Flag3 = true
					v4(p2, p3)
					Flag3 = false
				end
			end)
			
			if not Flag2 then
				Callback1 = RequestResult
			end
			return function()
				-- upvalues: Flag (ref), Callback1 (ref)
				if Flag then return end
				Flag = true
				
				if Callback1 ~= nil then
					Callback1()
					Callback1 = nil
				end
			end
		end
	}
end
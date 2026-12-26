-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.0ms ]]

local HttpService = game:GetService("HttpService")

local function toError(Err)
	if typeof(Err) ~= "table" or typeof(Err.message) ~= "string" then
		return { message = debug.traceback((tostring(Err))) }
	end
	local T = {}
	
	for i, Value in Err do
		if typeof(i) == "string" then
			T[i] = Value
		end
	end
	return T
end

return function(p1)
	-- upvalues: HttpService (copy), toError (copy)
	local ReconnectInterval = p1.reconnectInterval or 2
	local WebSocketService = p1.webSocketService
	local T = {}
	local T1 = {}
	local List = {}
	local v1 = nil
	local Flag = false
	local Flag1 = false
	
	local function methodNames() --[[ Line: 79 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T (copy)
		local List = {}
		
		for i in T do
			table.insert(List, i)
		end
		table.sort(List)
		
		return List
	end
	
	local Methods = {
		hello = function()
			-- upvalues: List (copy), T (copy), methodNames (copy)
			local Data = { contexts = table.clone(List) }
			Data.methods = methodNames()
			
			return Data
		end
	}
	
	local function sendHello() --[[ Line: 92 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: v1 (ref), HttpService (upval), Methods (copy)
		local v2 = v1
		
		if v2 ~= nil then
			pcall(function()
				-- upvalues: v2 (copy), HttpService (upval), Methods (upval)
				v2:Send(HttpService:JSONEncode({
					jsonrpc = "2.0",
					method = "shell.hello",
					params = Methods.hello()
				}))
			end)
		end
	end
	
	T["shell.methods"] = function()
		-- upvalues: Methods (copy)
		return Methods.hello()
	end
	
	function Methods.registerMethods(Text: string, List)
		-- upvalues: T1 (copy), T (copy), v1 (ref), HttpService (upval), Methods (copy), sendHello (copy)
		if Text == "" or string.find(Text, ".", 1, true) then
			error(`DevShell: namespace "{Text}" must be non-empty and contain no "."`, 2)
		end
		if Text == "shell" then
			error("DevShell: namespace \"shell\" is reserved", 2)
		end
		local Entry = T1[Text] and T1[Text][List]
		
		if Entry then
			return Entry
		end
		local T2 = {}
		
		for i, Value in List do
			local Text1: string = `{Text}.{i}`
			
			if T[Text1] ~= nil then
				error(`DevShell: method "{Text1}" is already registered`, 2)
			end
			T2[Text1] = Value
		end
		for i1, Value in T2 do
			T[i1] = Value
		end
		sendHello()
		local function unregister()
			-- upvalues: T2 (ref), T (upval), T1 (upval), Text (copy), List (copy), unregister (copy), v1 (upval), HttpService (upval), Methods (upval)
			for i, Value in T2 do
				if T[i] == Value then
					T[i] = nil
				end
			end
			T2 = {}
			local Entry = T1[Text]
			
			if Entry and Entry[List] == unregister then
				Entry[List] = nil
			end
			local v2 = v1
			
			if v2 ~= nil then
				pcall(function()
					-- upvalues: v2 (copy), HttpService (upval), Methods (upval)
					v2:Send(HttpService:JSONEncode({
						jsonrpc = "2.0",
						method = "shell.hello",
						params = Methods.hello()
					}))
				end)
			end
		end
		
		T1[Text] = T1[Text] or {}
		T1[Text][List] = unregister
		
		return unregister
	end
	
	function Methods.handleRequest(p2)
		-- upvalues: T (copy), toError (upval)
		local IsTable = typeof(p2) == "table"
		local Data = {
			result = nil,
			error = nil,
			id = if IsTable then p2.id else nil,
			jsonrpc = if IsTable then p2.jsonrpc else nil
		}
		
		if not IsTable or typeof(p2.method) ~= "string" then
			Data.error = { message = "Invalid JSON-RPC request" }
			
			return Data
		end
		local Entry = T[p2.method]
		
		if Entry == nil and not string.find(p2.method, ".", 1, true) then
			Entry = T[`memory.{p2.method}`]
		end
		if Entry == nil then
			Data.error = {
				message = string.format("Unknown method \"%s\"", p2.method)
			}
			
			return Data
		end
		local Success, Result = xpcall(function()
			-- upvalues: Entry (ref), p2 (copy)
			return Entry(p2.params)
		end, toError)
		
		if Success then
			Data.result = Result
		else
			Data.error = Result
		end
		return Data
	end
	
	function Methods.isConnected(): boolean
		-- upvalues: v1 (ref)
		return v1 ~= nil
	end
	
	local ConnectWithRetry = nil
	
	local function tryConnect(): boolean
		-- upvalues: v1 (ref), WebSocketService (ref), p1 (copy), Flag (ref), ReconnectInterval (copy), ConnectWithRetry (ref), HttpService (upval), Methods (copy), sendHello (copy)
		if v1 ~= nil then
			return true
		end
		local WebSocketService1 = WebSocketService
		
		if WebSocketService1 == nil then
			return false
		end
		local Success, Result = pcall(function()
			-- upvalues: WebSocketService1 (copy), p1 (upval)
			return WebSocketService1:CreateClient(p1.host)
		end)
		
		if not Success or not Result then
			return false
		end
		v1 = Result
		Result.Closed:Connect(function()
			-- upvalues: v1 (upval), Result (copy), Flag (upval), ReconnectInterval (upval), ConnectWithRetry (upval)
			if v1 ~= Result then return end
			v1 = nil
			
			if Flag then
				task.delay(ReconnectInterval, ConnectWithRetry)
			end
		end)
		Result.MessageReceived:Connect(function(Input)
			-- upvalues: HttpService (upval), Result (copy), Methods (upval)
			pcall(function()
				-- upvalues: HttpService (upval), Input (copy), Result (upval), Methods (upval)
				local Data = HttpService:JSONDecode(Input)
				
				if typeof(Data) ~= "table" or Data.id ~= nil then
					Result:Send(HttpService:JSONEncode(Methods.handleRequest(Data)))
				end
			end)
		end)
		sendHello()
		return true
	end
	
	ConnectWithRetry = function()
		-- upvalues: Flag1 (ref), Flag (ref), v1 (ref), tryConnect (copy), ReconnectInterval (copy)
		if not Flag1 and Flag then
			Flag1 = true
			task.spawn(function()
				-- upvalues: Flag (upval), v1 (upval), tryConnect (upval), ReconnectInterval (upval), Flag1 (upval)
				while Flag and v1 == nil and not tryConnect() do
					task.wait(ReconnectInterval)
				end
				Flag1 = false
			end)
		end
	end
	
	function Methods.start(p2)
		-- upvalues: List (copy), v1 (ref), HttpService (upval), Methods (copy), Flag (ref), p1 (copy), WebSocketService (ref), ConnectWithRetry (ref), sendHello (copy)
		if not table.find(List, p2.context) then
			table.insert(List, p2.context)
			sendHello()
		end
		if Flag or not p1.enabled then return end
		if WebSocketService == nil then
			local Success, Result = pcall(function()
				return game:GetService("WebSocketService")
			end)
			
			if not Success or Result == nil then return end
			WebSocketService = Result
		end
		Flag = true
		ConnectWithRetry()
	end
	
	function Methods.stop()
		-- upvalues: Flag (ref), v1 (ref)
		Flag = false
		local v2 = v1
		v1 = nil
		
		if v2 then
			pcall(function()
				-- upvalues: v2 (copy)
				v2:Close()
			end)
		end
	end
	
	return Methods
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

game:DefineFastFlag("LuaAppEnableCompactDataModelPayload", false)
game:DefineFastFlag("LuaAppEnableWebViewStateTrackerInDataModelStreaming", false)
local LuaAppDisableDataModelStreamingInStudio = game:DefineFastFlag("LuaAppDisableDataModelStreamingInStudio", false)
local RunService = game:GetService("RunService")
local Parent = script.Parent.Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagLuaAppEnableInExperienceDataModelStreamStarter = SharedFlagsModule.FFlagLuaAppEnableInExperienceDataModelStreamStarter
local FFlagEnableWebViewStateTracker = SharedFlagsModule.FFlagEnableWebViewStateTracker
local DataModelStreaming = require(Parent.Loggers).Logger:new("DataModelStreaming")
local HttpService = game:GetService("HttpService")
local GetDataModelRootModule = require(script.Parent.getDataModelRoot)
local CompactDataModelPayloadModule = require(script.Parent.compactDataModelPayload)
local WebViewStateTracker = require(Parent.WebViewUtils).WebViewStateTracker
local v1 = require(script.Parent.getDataModelStreamAllowedHosts)()
local Index = 0
local v2 = nil
local WebSocketService = nil
local Success, _ = pcall(function()
	-- upvalues: WebSocketService (ref)
	WebSocketService = game:GetService("WebSocketService")
end)

if Success then
	local function splitIntoChunks(Text: string, A: number)
		local Segments = {}
		
		for i = 1, #Text, A do
			table.insert(Segments, (string.sub(Text, i, i + A - 1)))
		end
		return Segments
	end
	
	local function streamDataModel(p1, Guid, p2)
		-- upvalues: WebViewStateTracker (copy), FFlagEnableWebViewStateTracker (copy), HttpService (copy), CompactDataModelPayloadModule (copy), GetDataModelRootModule (copy), DataModelStreaming (copy), splitIntoChunks (copy)
		local Success, Result = pcall(function()
			-- upvalues: WebViewStateTracker (upval), FFlagEnableWebViewStateTracker (upval), HttpService (upval), CompactDataModelPayloadModule (upval), GetDataModelRootModule (upval), p2 (copy)
			if WebViewStateTracker and FFlagEnableWebViewStateTracker and game:GetFastFlag("LuaAppEnableWebViewStateTrackerInDataModelStreaming") and WebViewStateTracker.isOpen() then
				return HttpService:JSONEncode({
					type = "webview",
					webViewMetadata = WebViewStateTracker.getWebViewMetadata()
				})
			elseif game:GetFastFlag("LuaAppEnableCompactDataModelPayload") then
				return HttpService:JSONEncode(CompactDataModelPayloadModule(GetDataModelRootModule(p2)))
			else
				return HttpService:JSONEncode(GetDataModelRootModule(p2))
			end
		end)
		
		if not Success then
			DataModelStreaming:error(`Error encoding data model: {Result}`)
			
			return
		end
		DataModelStreaming:info(`Streaming data model, total size: {#Result}`)
		local SplitIntoChunksResult = splitIntoChunks(Result, 262144)
		local CountSplitIntoChunksResult = #SplitIntoChunksResult
		
		for i, Value in ipairs(SplitIntoChunksResult) do
			p1:Send(`DM_STREAM_CHUNK:{Guid}:{CountSplitIntoChunksResult}:{i}:{Value}`)
		end
	end
	
	local function getHostToTry() --[[ Line: 83 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: v2 (ref), Index (ref), v1 (copy)
		if v2 then
			return v2
		else
			Index += 1
			
			return if #v1 < Index then nil else v1[Index]
		end
	end
	
	local function startDataModelStreamWsClient(Text)
		-- upvalues: v2 (ref), Index (ref), v1 (copy), WebSocketService (ref), DataModelStreaming (copy), startDataModelStreamWsClient (copy), HttpService (copy), streamDataModel (copy), getHostToTry (copy)
		local HostToTry = getHostToTry()
		if not HostToTry then return end
		local Text1: string = HostToTry
		
		if Text then
			Text1 ..= "/?source=" .. Text
		end
		local Result1 = nil
		local Success, Result = pcall(function()
			-- upvalues: WebSocketService (upval), Text1 (ref)
			return WebSocketService:CreateClient(Text1)
		end)
		
		if Success and Result then
			Result1 = Result
			Result1.Closed:Connect(function()
				-- upvalues: startDataModelStreamWsClient (upval), Text (copy)
				startDataModelStreamWsClient(Text)
			end)
			Result1.MessageReceived:Connect(function(Text)
				-- upvalues: v2 (upval), HostToTry (copy), HttpService (upval), streamDataModel (upval), Result1 (ref)
				v2 = HostToTry
				
				if Text:match("%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x") then
					print("[" .. "DataModelStreaming" .. "] uuid[" .. Text .. "]")
				end
				local Success, Result = pcall(function()
					-- upvalues: HttpService (upval), Text (copy)
					return HttpService:JSONDecode(Text)
				end)
				
				if Success and Result.type == "data_model" then
					local Guid = HttpService:GenerateGUID(false)
					
					if Result.request_id then
						Guid = Result.request_id
					end
					streamDataModel(Result1, Guid, Result.properties)
				end
			end)
		else
			DataModelStreaming:error("Failed to create WebSocket client")
		end
	end
	
	local function initDataModelStreamWsClientWithVPNGate(p3)
		-- upvalues: WebSocketService (ref), startDataModelStreamWsClient (copy)
		local Success, Result = pcall(function()
			-- upvalues: WebSocketService (upval)
			return WebSocketService:CreateClient("ws://10.110.101.222:5052")
		end)
		
		if Success and Result then
			Result.MessageReceived:Connect(function(_)
				-- upvalues: Result (copy), startDataModelStreamWsClient (upval), p3 (copy)
				pcall(function()
					-- upvalues: Result (upval)
					Result:Close()
				end)
				startDataModelStreamWsClient(p3)
			end)
		end
	end
	
	return function(p3)
		-- upvalues: FFlagLuaAppEnableInExperienceDataModelStreamStarter (copy), LuaAppDisableDataModelStreamingInStudio (copy), RunService (copy), initDataModelStreamWsClientWithVPNGate (copy)
		local p4 = if FFlagLuaAppEnableInExperienceDataModelStreamStarter then p3 or "ua" else nil
		
		if not LuaAppDisableDataModelStreamingInStudio or not RunService:IsStudio() then
			initDataModelStreamWsClientWithVPNGate(p4)
		end
	end
else
	return function(_)
		-- upvalues: DataModelStreaming (copy)
		DataModelStreaming:error("WebSocketService is not available...")
	end
end
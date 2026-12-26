-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Parent = script:FindFirstAncestor("ScreenTime").Parent
local Url = require(Parent.Http).Url
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Logging = require(Parent.AppCommonLib).Logging
local ArgCheckModule = require(Parent.ArgCheck)
local Config = {
	GET_INSTRUCTIONS = { errorCode = "number", instructions = "table" },
	INSTRUCTION = {
		type = "number",
		instructionName = "string",
		serialId = "string",
		title = "string",
		message = "string",
		url = "string",
		modalType = "number",
		data = "string"
	},
	REPORT_EXECUTION = { errorCode = "number" }
}
local Url1 = UrlBuilder.new({
	path = "timed-entertainment-allowance/v1/instructions",
	base = Url.APIS_URL
})()
local Url2 = UrlBuilder.new({
	path = "timed-entertainment-allowance/v1/reportExecute",
	base = Url.APIS_URL
})()
local Url3 = UrlBuilder.new({ path = "v1/logout", base = Url.AUTH_URL })()

local function checkFormat(GetInstructions, p1)
	for i, GetInstruction in pairs(GetInstructions) do
		assert(p1[i] ~= nil, "Missing key")
		assert(type(p1[i]) == GetInstruction, "Wrong type")
	end
end

return {
	httpService = nil,
	new = function(Module, HttpService)
		-- upvalues: ArgCheckModule (copy)
		ArgCheckModule.isNotNil(HttpService, "httpService")
		local Data = { httpService = HttpService }
		setmetatable(Data, Module)
		Module.__index = Module
		
		return Data
	end,
	getInstructions = function(p2, Callback)
		-- upvalues: ArgCheckModule (copy), Url1 (copy), checkFormat (copy), Config (copy), Logging (copy)
		ArgCheckModule.isNotNil(p2.httpService, "httpService")
		ArgCheckModule.isNotNil(Callback, "callback")
		p2.httpService:RequestInternal({ Method = "GET", Url = Url1 }):Start(function(p3, p4)
			-- upvalues: p2 (copy), checkFormat (upval), Config (upval), Logging (upval), Url1 (upval), Callback (copy)
			local Flag = false
			local Instructions = {}
			local Flag1 = nil
			local Str = nil
			
			if p3 then
				if p4.StatusCode == 401 then
					Flag1 = false
					Flag = true
					Str = "Unauthorized"
				elseif p4.StatusCode < 200 or p4.StatusCode >= 400 then
					Flag1 = false
					Str = "Status code: " .. p4.StatusCode
				else
					Flag1, Str = pcall(function()
						-- upvalues: p2 (upval), p4 (copy), checkFormat (upval), Config (upval), Instructions (ref)
						local Data = p2.httpService:JSONDecode(p4.Body)
						checkFormat(Config.GET_INSTRUCTIONS, Data)
						assert(Data.errorCode == 0, "Error code is not 0")
						
						for _, Instruction in ipairs(Data.instructions) do
							checkFormat(Config.INSTRUCTION, Instruction)
						end
						Instructions = Data.instructions
					end)
				end
			else
				Flag1 = false
				Str = "Connection error"
			end
			if not Flag1 then
				Logging.warn("HttpRequests" .. " getInstructions failed: " .. Url1 .. ", " .. Str)
			end
			Callback(Flag1, Flag, Instructions)
		end)
	end,
	reportExecution = function(p3, InstructionName, SerialId, Callback)
		-- upvalues: ArgCheckModule (copy), Url2 (copy), checkFormat (copy), Config (copy), Logging (copy)
		ArgCheckModule.isNotNil(p3.httpService, "httpService")
		p3.httpService:RequestInternal({
			Method = "POST",
			Url = Url2,
			Headers = { ["Content-Type"] = "application/json" },
			Body = p3.httpService:JSONEncode({
				instructionName = InstructionName,
				serialId = SerialId,
				execTime = os.date("%Y-%m-%dT%H:%M:%SZ")
			})
		}):Start(function(p4, p5)
			-- upvalues: p3 (copy), checkFormat (upval), Config (upval), Logging (upval), Url2 (upval), Callback (copy)
			local Flag = nil
			local Str = nil
			if p4 then
				if p5.StatusCode < 200 and p5.StatusCode >= 400 then
					Flag = false
					Str = "Status code: " .. p5.StatusCode
				else
					Flag, Str = pcall(function()
						-- upvalues: p3 (upval), p5 (copy), checkFormat (upval), Config (upval)
						local Data = p3.httpService:JSONDecode(p5.Body)
						checkFormat(Config.REPORT_EXECUTION, Data)
						assert(Data.errorCode == 0, "Error code is not 0")
					end)
				end
			else
				Flag = false
				Str = "Connection error"
			end
			if not Flag then
				Logging.warn("HttpRequests" .. " reportExecution failed: " .. Url2 .. ", " .. Str)
			end
			if Callback ~= nil then
				Callback(Flag)
			end
		end)
	end,
	logout = function(p3)
		-- upvalues: ArgCheckModule (copy), Url3 (copy)
		ArgCheckModule.isNotNil(p3.httpService, "httpService")
		local RequestInternalResult = p3.httpService:RequestInternal({
			Method = "POST",
			Body = "",
			Url = Url3,
			Headers = { ["Content-Type"] = "application/json" }
		})
		pcall(function()
			-- upvalues: RequestInternalResult (copy)
			RequestInternalResult:Start(function(_, _) end)
		end)
	end
}
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local PioneerUtils = script:FindFirstAncestor("PioneerUtils")
local Parent = PioneerUtils.Parent
local FetchModule = require(Parent.Fetch)
local FetchFunction = FetchModule.fetch
local Response = FetchModule.Response
local PromiseModule = require(Parent.Promise)
local Url = require(Parent.Http).Url
local PioneerLeaveReasonModule = require(PioneerUtils.PioneerLeaveReason)
local IsPioneerLaunchModule = require(PioneerUtils.isPioneerLaunch)
local LeaveExperienceModule = require(PioneerUtils.leaveExperience)
local Formatted = string.format("%s/users/authenticated/app-launch-info", Url.USERS_URL)

local function fetchIsConfirmedThirteenPlus()
	-- upvalues: PromiseModule (copy), FetchFunction (copy), Formatted (copy), Response (copy)
	return PromiseModule.new(function(Callback: (any) -> ())
		-- upvalues: FetchFunction (upval), Formatted (upval), Response (upval)
		local v1 = FetchFunction(Formatted, { method = "GET" }):catch(function()
			-- upvalues: Response (upval)
			return Response.error()
		end):expect()
		
		if v1.ok then
			local v2 = v1:json():catch(function()
				return nil
			end):expect()
			Callback(typeof(v2) == "table" and typeof(v2.ageBracket) == "number" and v2.ageBracket ~= 1)
		else
			Callback(false)
		end
	end)
end

return function(p1, Callback: () -> ())
	-- upvalues: IsPioneerLaunchModule (copy), PromiseModule (copy), FetchFunction (copy), Formatted (copy), Response (copy), LeaveExperienceModule (copy), PioneerLeaveReasonModule (copy)
	local function stay() --[[ Line: 48 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Callback (copy)
		if Callback then
			Callback()
		end
	end
	
	if IsPioneerLaunchModule() then
		if p1 then
			return PromiseModule.new(function(Callback: (any) -> ())
				-- upvalues: FetchFunction (upval), Formatted (upval), Response (upval)
				local v1 = FetchFunction(Formatted, { method = "GET" }):catch(function()
					-- upvalues: Response (upval)
					return Response.error()
				end):expect()
				
				if v1.ok then
					local v2 = v1:json():catch(function()
						return nil
					end):expect()
					Callback(typeof(v2) == "table" and typeof(v2.ageBracket) == "number" and v2.ageBracket ~= 1)
				else
					Callback(false)
				end
			end):andThen(function(Result): boolean
				-- upvalues: Callback (copy), LeaveExperienceModule (upval), PioneerLeaveReasonModule (upval), stay (copy)
				if Result then
					stay()
				else
					LeaveExperienceModule(PioneerLeaveReasonModule.AccountUnder13)
				end
				return not Result
			end)
		else
			stay()
		end
	else
		stay()
	end
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpModule = require(Parent.Http)
local _ = require(Parent.HttpClient)
local FStringArgusApiUrlBaseModule = require(DataHydration.Moments.FStringArgusApiUrlBase)

local function normalizeBaseUrl(Text: string): string
	if Text:sub(#Text) == "/" then
		return Text:sub(1, #Text - 1)
	else
		return Text
	end
end

local function normalizePath(Text: string): string --[[ Line: 22 | Recovered 1 call inlined by the compiler ]]
	return if Text:sub(1, 1) == "/" then Text else `/{Text}`
end

local function getFStringApiUrlBase() --[[ Line: 30 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FStringArgusApiUrlBaseModule (copy)
	local FStringArgusApiUrlBaseModuleResult: string = FStringArgusApiUrlBaseModule()
	
	if FStringArgusApiUrlBaseModuleResult == "" then
		return nil
	else
		local Segment = if FStringArgusApiUrlBaseModuleResult:sub(#FStringArgusApiUrlBaseModuleResult) == "/" then FStringArgusApiUrlBaseModuleResult:sub(1, #FStringArgusApiUrlBaseModuleResult - 1) else FStringArgusApiUrlBaseModuleResult
		
		return if Segment:match("^https?://") == nil then nil else Segment
	end
end

return function(Str: string)
	-- upvalues: FStringArgusApiUrlBaseModule (copy), HttpModule (copy), getFStringApiUrlBase (copy), normalizePath (copy)
	assert(type(Str) == "string", "path must be a string")
	local LocalPlayer = game:GetService("Players").LocalPlayer
	local FStringApiUrlBase = getFStringApiUrlBase()
	local ApisUrl = if FStringApiUrlBase == nil then HttpModule.Url.APIS_URL else FStringApiUrlBase
	local Segment = if ApisUrl:sub(#ApisUrl) == "/" then ApisUrl:sub(1, #ApisUrl - 1) else ApisUrl
	local Text: string = `{Segment}{normalizePath(Str)}`
	
	if Segment == "https://apis.roblox.com" or LocalPlayer == nil then
		return Text, nil
	else
		return Text, {
			["robloxctx-authenticated-userid"] = tostring(LocalPlayer.UserId)
		}
	end
end
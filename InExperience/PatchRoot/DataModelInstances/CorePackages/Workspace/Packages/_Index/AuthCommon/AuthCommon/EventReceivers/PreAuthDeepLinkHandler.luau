-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local UserModule = require(AuthCommon.Thunks.User)
local Default = require(Parent.LinkingProtocol).LinkingProtocol.default
local PreAuthDeepLinkMapModule = require(script.Parent.PreAuthDeepLinkMap)
local FFlagEnablePreAuthDeepLinkHandlerModule = require(AuthCommon.Flags.FFlagEnablePreAuthDeepLinkHandler)

local function parseQueryParams(Text: string)
	local T = {}
	local _, EndIndex = string.find(Text, "?")
	
	if not EndIndex then
		return T
	end
	for i in string.gmatch(string.sub(Text, EndIndex + 1), "[^&]+") do
		local Match, Match2 = string.match(i, "([^=]+)=?(.*)")
		
		if Match then
			T[string.lower(Match)] = Match2 or ""
		end
	end
	return T
end

local function matchesPattern(Pattern, Text: string): boolean --[[ Line: 70 | Recovered 2 calls inlined by the compiler ]]
	return string.match(Text, Pattern) ~= nil
end

local function userIsAuthenticated(): boolean --[[ Line: 74 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UserModule (copy)
	return UserModule.fromLocalStorage().userId ~= -1
end

local function isPreauthDeeplink(Text: string): boolean
	-- upvalues: PreAuthDeepLinkMapModule (copy), matchesPattern (copy)
	if not Text or Text == "" then
		return false
	end
	local Lowered = string.lower(Text)
	
	for _, Value in ipairs(PreAuthDeepLinkMapModule) do
		if matchesPattern(Value.regexPattern, Lowered) then
			return true
		end
	end
	return false
end

local function firePreauthDeeplink(Text: string, p1)
	-- upvalues: UserModule (copy), PreAuthDeepLinkMapModule (copy), parseQueryParams (copy), userIsAuthenticated (copy), matchesPattern (copy)
	if not Text or Text == "" then
		return nil
	end
	local Lowered = string.lower(Text)
	local UserIsAuthenticatedResult: boolean = userIsAuthenticated()
	
	for _, Value in ipairs(PreAuthDeepLinkMapModule) do
		if matchesPattern(Value.regexPattern, Lowered) then
			if Value.preauthOnly and UserIsAuthenticatedResult then
				return nil
			else
				return Value.handler(parseQueryParams(Text), p1)
			end
		end
	end
	return nil
end

local function registerPatterns()
	-- upvalues: PreAuthDeepLinkMapModule (copy), Default (copy)
	for _, Value in ipairs(PreAuthDeepLinkMapModule) do
		Default:registerURL((Value.regexPattern:gsub("%%", "\\")))
	end
end

if FFlagEnablePreAuthDeepLinkHandlerModule then
	registerPatterns()
end
return {
	isPreauthDeeplink = isPreauthDeeplink,
	firePreauthDeeplink = firePreauthDeeplink
}
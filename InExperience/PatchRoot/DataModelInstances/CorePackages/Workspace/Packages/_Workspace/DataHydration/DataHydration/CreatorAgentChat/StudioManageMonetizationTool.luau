-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.7ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local _ = require(script.Parent.types)
local MonetizationClientToolModule = require(script.Parent.monetizationClientTool)
local FFlagCreatorAgentChatMonetizationOneConsentModule = require(script.Parent.FFlagCreatorAgentChatMonetizationOneConsent)
local FFlagBuildExperienceRemoveDevProductPriceCap = require(Parent.SharedFlags).FFlagBuildExperienceRemoveDevProductPriceCap
local FFlagBuildExperienceGamePassRemoveFromInventory = require(Parent.SharedFlags).FFlagBuildExperienceGamePassRemoveFromInventory
local StudioManageDevProductToolModule = require(script.Parent.StudioManageDevProductTool)
local StudioManageGamePassToolModule = require(script.Parent.StudioManageGamePassTool)
local ToolName = StudioManageDevProductToolModule.TOOL_NAME
local MaximumSafeInteger = MonetizationClientToolModule.MAXIMUM_SAFE_INTEGER
local Text = "Per-kind ranges are checked on the client: developerProduct " .. (if FFlagBuildExperienceRemoveDevProductPriceCap then "at least 1" else "1 through 100") .. ", gamePass 1 through 999,999,999, subscription at least 49."
local Config = {
	developerproduct = "developerProduct",
	gamepass = "gamePass",
	subscription = "subscription"
}
local Config1 = {
	developerProduct = "productId",
	gamePass = "gamePassId",
	subscription = "subscriptionId"
}
local Config2 = {
	developerProduct = {
		"gamePassId",
		"subscriptionId",
		"productType",
		"cancelRenewals",
		"createAndGoLive"
	},
	gamePass = {
		"productId",
		"subscriptionId",
		"productType",
		"cancelRenewals"
	},
	subscription = { "productId", "gamePassId" }
}

local function resolveKind(p1) --[[ Line: 79 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: Config (copy)
	return if typeof(p1) == "table" and typeof(p1.kind) == "string" then Config[string.lower(p1.kind)] else nil
end

local function describeKindError(p1): string
	if typeof(p1) == "table" and p1.kind ~= nil then
		return ("Unsupported kind '%s'. Use developerProduct, gamePass or subscription."):format((tostring(p1.kind)))
	else
		return "kind is required: developerProduct, gamePass or subscription."
	end
end

local function findCrossKindError(p1, Kind)
	-- upvalues: Config2 (copy), Config1 (copy), FFlagBuildExperienceGamePassRemoveFromInventory (copy)
	for _, Value in Config2[Kind] do
		if p1[Value] ~= nil then
			local Setting = Config1[Kind]
			
			return if string.sub(Value, -2) == "Id" then ("%s does not apply to kind=%s. Use %s."):format(Value, Kind, Setting) else ("%s does not apply to kind=%s."):format(Value, Kind)
		end
	end
	return if Kind == "subscription" or typeof(p1.action) ~= "string" or string.lower(p1.action) ~= "delete" then if FFlagBuildExperienceGamePassRemoveFromInventory and Kind ~= "gamePass" and typeof(p1.action) == "string" and string.lower(p1.action) == "removefrominventory" then "removeFromInventory is only supported for kind=gamePass." else nil else "delete is only supported for kind=subscription."
end

local Data = {
	developerProduct = function(p2)
		-- upvalues: StudioManageDevProductToolModule (copy)
		return StudioManageDevProductToolModule.parseManageDevProductInput(p2), nil
	end,
	gamePass = function(p2)
		-- upvalues: StudioManageGamePassToolModule (copy)
		return StudioManageGamePassToolModule.parseInput(p2, true)
	end,
	subscription = require(script.Parent.StudioManageSubscriptionTool).parseInput
}

local function withLegacyKind(Tbl) --[[ Line: 182 | Recovered 1 call inlined by the compiler ]]
	if typeof(Tbl) == "table" then
		local Copy = table.clone(Tbl)
		Copy.kind = "developerProduct"
		
		return Copy
	else
		return Tbl
	end
end

return {
	TOOL_NAME = "manage_monetization",
	KINDS = { "developerProduct", "gamePass", "subscription" },
	resolveKind = resolveKind,
	createLocalToolDefinition = function(List)
		-- upvalues: FFlagBuildExperienceGamePassRemoveFromInventory (copy), MaximumSafeInteger (copy), Text (copy), FFlagCreatorAgentChatMonetizationOneConsentModule (copy)
		local T = {}
		
		for _, Value in List do
			T[Value] = true
		end
		local IsGamePass: boolean = T.gamePass == true or T.subscription == true
		local List1 = {
			"create",
			"list",
			"update",
			"activate",
			"deactivate"
		}
		
		if T.subscription then
			table.insert(List1, "delete")
		end
		if FFlagBuildExperienceGamePassRemoveFromInventory and T.gamePass then
			table.insert(List1, "removeFromInventory")
		end
		return {
			name = "manage_monetization",
			inputSchema = {
				type = "object",
				additionalProperties = false,
				required = { "kind", "action" },
				properties = {
					kind = { type = "string", enum = List },
					action = { type = "string", enum = List1 },
					name = { type = "string" },
					description = { type = "string" },
					priceInRobux = {
						type = "integer",
						minimum = 1,
						maximum = MaximumSafeInteger,
						description = Text
					},
					productId = if T.developerProduct then { type = "integer" } else nil,
					gamePassId = if T.gamePass then {
						type = "integer",
						minimum = 1,
						maximum = MaximumSafeInteger
					} else nil,
					subscriptionId = if T.subscription then { type = "string" } else nil,
					productType = if T.subscription then {
						type = "string",
						enum = { "consumable", "currency", "durable" }
					} else nil,
					cancelRenewals = if T.subscription then { type = "boolean" } else nil,
					imageAssetId = {
						type = "integer",
						minimum = 1,
						maximum = MaximumSafeInteger
					},
					createAndGoLive = if FFlagCreatorAgentChatMonetizationOneConsentModule and IsGamePass then {
						type = "boolean",
						description = "Only for create of a gamePass or subscription when the creator explicitly requests creation and going live in one approval. Creation stays off sale or inactive until a supported benefit is published and verified; custom or uncertain wiring stays off without another approval."
					} else nil
				}
			}
		}
	end,
	forKind = function(Kind, p2)
		-- upvalues: Config (copy), MonetizationClientToolModule (copy), ToolName (copy), describeKindError (copy), findCrossKindError (copy), Data (copy), resolveKind (copy), withLegacyKind (copy)
		local function isKindEnabled(Kind): boolean --[[ Line: 196 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: p2 (copy)
			return Kind == "developerProduct" or (p2 == nil or p2[Kind] == true)
		end
		
		local function ownsRequest(p3): boolean
			-- upvalues: Config (upval), Kind (copy), p2 (copy), isKindEnabled (copy), resolveKind (upval)
			local ResolveKindResult = resolveKind(p3)
			
			return if ResolveKindResult == nil then Kind == "developerProduct" else ResolveKindResult == Kind or Kind == "developerProduct" and not isKindEnabled(ResolveKindResult)
		end
		
		local function findRequestInTurnState(p3, Tbl)
			-- upvalues: MonetizationClientToolModule (upval), Kind (copy), ToolName (upval), Config (upval), p2 (copy), isKindEnabled (copy), withLegacyKind (upval), resolveKind (upval)
			local T = if Tbl == nil then {} else table.clone(Tbl)
			local ManageMonetization = nil
			local ManageMonetization2 = nil
			local ManageMonetization3 = nil
			local ManageMonetization4 = nil
			while true do
				ManageMonetization, ManageMonetization2, ManageMonetization3, ManageMonetization4 = MonetizationClientToolModule.findRequestInTurnState(p3, "manage_monetization", T)
				if ManageMonetization == nil then
					if Kind ~= "developerProduct" then
						return nil, nil, nil, nil
					end
					local RequestInTurnState, RequestInTurnState2, RequestInTurnState3, RequestInTurnState4 = MonetizationClientToolModule.findRequestInTurnState(p3, ToolName, T)
					
					if RequestInTurnState == nil then
						return nil, nil, nil, nil
					end
					local WithLegacyKindResult = withLegacyKind(RequestInTurnState2)
					return RequestInTurnState, WithLegacyKindResult, RequestInTurnState3, RequestInTurnState4
				else
					local ResolveKindResult = resolveKind(ManageMonetization2)
					
					if if ResolveKindResult == nil then Kind == "developerProduct" else ResolveKindResult == Kind or Kind == "developerProduct" and not isKindEnabled(ResolveKindResult) then
						return ManageMonetization, ManageMonetization2, ManageMonetization3, ManageMonetization4
					end
					T[ManageMonetization] = true
				end
			end
		end
		
		local function parseInput(Tbl)
			-- upvalues: Config (upval), describeKindError (upval), Kind (copy), findCrossKindError (upval), Data (upval), resolveKind (upval)
			local ResolveKindResult = resolveKind(Tbl)
			
			if ResolveKindResult == nil then
				return nil, describeKindError(Tbl)
			elseif ResolveKindResult ~= Kind then
				return nil, ("kind=%s is not available in this session."):format(ResolveKindResult), "kind_unavailable"
			else
				local CrossKindError = findCrossKindError(Tbl, Kind)
				
				if CrossKindError == nil then
					local Copy = table.clone(Tbl)
					Copy.kind = nil
					
					return Data[Kind](Copy)
				else
					return nil, CrossKindError
				end
			end
		end
		
		return {
			TOOL_NAME = "manage_monetization",
			KIND = Kind,
			findRequestInTurnState = findRequestInTurnState,
			parseInput = parseInput,
			getActionKind = MonetizationClientToolModule.getActionKind,
			formatResultContent = function(Tbl)
				-- upvalues: Kind (copy), MonetizationClientToolModule (upval)
				if typeof(Tbl) == "table" and Tbl.kind == nil then
					Tbl = table.clone(Tbl)
					Tbl.kind = Kind
				end
				return MonetizationClientToolModule.formatResultContent(Tbl)
			end,
			formatRejectionContent = function(p4, p5)
				-- upvalues: MonetizationClientToolModule (upval), Kind (copy)
				return MonetizationClientToolModule.formatRejectionContent(p4, p5, Kind)
			end,
			findManageDevProductRequestInTurnState = findRequestInTurnState,
			parseManageDevProductInput = parseInput,
			resolveRequestKind = resolveKind
		}
	end
}
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local PreviewSpecsTypesModule = require(script.Parent.PreviewSpecsTypes)

local function optionalString(Agent) --[[ Line: 9 | Recovered 6 calls inlined by the compiler ]]
	return if typeof(Agent) == "string" then Agent else nil
end

local function decodePinned(Pinned) --[[ Line: 14 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: PreviewSpecsTypesModule (copy)
	return if Pinned == PreviewSpecsTypesModule.PreviewSpecPinned.Pr or Pinned == PreviewSpecsTypesModule.PreviewSpecPinned.Hash then Pinned else nil
end

local function decodeItem(p1)
	-- upvalues: PreviewSpecsTypesModule (copy), optionalString (copy), decodePinned (copy)
	if typeof(p1) ~= "table" then
		return nil
	end
	local PrNumber = p1.pr_number
	local Override = p1.override
	
	if typeof(PrNumber) == "number" and typeof(Override) == "string" and Override ~= "" then
		local Title = p1.title
		local PublishedAt = p1.published_at
		local Status = p1.status
		local OptionalStringResult = optionalString(Status) or PreviewSpecsTypesModule.PreviewSpecStatus.Unverified
		local Pinned = p1.pinned
		
		return {
			prNumber = PrNumber,
			title = optionalString(Title) or "",
			draft = p1.draft == true,
			override = Override,
			publishedAt = optionalString(PublishedAt),
			status = OptionalStringResult,
			pinned = decodePinned(Pinned)
		}
	else
		return nil
	end
end

return function(p1)
	-- upvalues: decodeItem (copy), optionalString (copy)
	if typeof(p1) ~= "table" then
		error("preview-specs: response is not an object")
	end
	if p1.schema_version ~= 1 then
		error(`preview-specs: unsupported schema_version {tostring(p1.schema_version)}`)
	end
	if typeof(p1.items) ~= "table" then
		error("preview-specs: items is not an array")
	end
	local Items = {}
	
	for _, Item in ipairs(p1.items) do
		local DecodeItemResult = decodeItem(Item)
		
		if DecodeItemResult ~= nil then
			table.insert(Items, DecodeItemResult)
		end
	end
	local Environment = p1.environment
	local OptionalStringResult = optionalString(Environment)
	local Agent = p1.agent
	local OptionalStringResult1 = optionalString(Agent)
	local RefreshedAt = p1.refreshed_at
	
	return {
		environment = OptionalStringResult,
		agent = OptionalStringResult1,
		refreshedAt = optionalString(RefreshedAt),
		items = Items
	}
end
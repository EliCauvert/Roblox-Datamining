-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local function decodeChips(ChipsUsedForGeneration)
	local List = {}
	
	if typeof(ChipsUsedForGeneration) ~= "table" then
		return List
	end
	for _, Value in ChipsUsedForGeneration do
		if typeof(Value) == "string" and Value ~= "" then
			table.insert(List, Value)
		end
	end
	return List
end

local function decodeCard(p1)
	-- upvalues: decodeChips (copy)
	if typeof(p1) == "table" then
		local Template = p1.template
		local Variant = p1.variant
		local Prompt = p1.prompt
		local VideoAssetId = p1.videoAssetId
		
		return if typeof(Template) == "string" and Template ~= "" and typeof(Variant) == "string" and Variant ~= "" and typeof(Prompt) == "string" and (VideoAssetId == nil or typeof(VideoAssetId) == "number") then {
			template = Template,
			variant = Variant,
			prompt = Prompt,
			chipsUsedForGeneration = decodeChips(p1.chipsUsedForGeneration),
			videoAssetId = VideoAssetId
		} else nil
	else
		return nil
	end
end

return function(p1)
	-- upvalues: decodeCard (copy)
	if typeof(p1) ~= "table" then
		error("build game cards response is not an object")
	end
	local GameCards = p1.gameCards
	
	if typeof(GameCards) ~= "table" then
		error("build game cards response is missing gameCards")
	end
	local Seed = p1.seed
	
	if typeof(Seed) ~= "string" or Seed == "" then
		error("build game cards response is missing seed")
	end
	local GameCards1 = {}
	
	for _, GameCard in GameCards do
		local DecodeCardResult = decodeCard(GameCard)
		
		if DecodeCardResult ~= nil then
			table.insert(GameCards1, DecodeCardResult)
		end
	end
	return {
		gameCards = GameCards1,
		seed = Seed,
		cursor = if typeof(p1.cursor) == "string" and p1.cursor ~= "" then p1.cursor else nil
	}
end
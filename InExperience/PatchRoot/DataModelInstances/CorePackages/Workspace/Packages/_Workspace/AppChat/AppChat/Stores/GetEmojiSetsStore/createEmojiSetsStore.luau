-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydrationModule = require(Parent.DataHydration)
local HttpClientModule = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local ReactionsModule = require(Parent.Reactions)
local _ = require(Parent.Signals)
local NewResult = require(AppChat.Logger):new(script.Name)
local ConstantsModule = require(script.Parent.Constants)
local _ = require(script.Parent.decodeEmojiSets)
local FetchEmojiSetsModule = require(script.Parent.Requests.fetchEmojiSets)

local function indexEmojis(EmojiSetsFallbackModule)
	-- upvalues: ReactionsModule (copy)
	local Config = { reactionTypeByEmoteId = {}, emoteIdByReactionType = {} }
	
	for _, Value in EmojiSetsFallbackModule do
		local ReactionTypeFromEmojiNameResult = ReactionsModule.Utils.reactionTypeFromEmojiName(Value.name)
		
		if ReactionTypeFromEmojiNameResult ~= nil then
			Config.reactionTypeByEmoteId[Value.id] = ReactionTypeFromEmojiNameResult
			Config.emoteIdByReactionType[ReactionTypeFromEmojiNameResult] = Value.id
		end
	end
	return Config
end

local IndexEmojisResult = indexEmojis((require(script.Parent.emojiSetsFallback)))

return function(p1)
	-- upvalues: DataHydrationModule (copy), NewResult (copy), HttpClientModule (copy), FetchEmojiSetsModule (copy), indexEmojis (copy), ConstantsModule (copy), PromiseModule (copy), IndexEmojisResult (copy)
	local p2 = p1 or {}
	local DataResolver = DataHydrationModule.createDataResolver({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataHydrationModule.createDataCache(),
		logError = function(p3)
			-- upvalues: NewResult (upval)
			NewResult:warning(`Error resolving emoji sets: {if type(p3) == "table" then `{p3.responseCode} {p3.errorMessage}` else tostring(p3)}`)
		end,
		fetchFn = function(_)
			-- upvalues: HttpClientModule (upval), FetchEmojiSetsModule (upval), p2 (copy), indexEmojis (upval), ConstantsModule (upval), PromiseModule (upval)
			return HttpClientModule.asPromise(FetchEmojiSetsModule(p2.network)):andThen(function(Result)
				-- upvalues: indexEmojis (upval), ConstantsModule (upval), PromiseModule (upval)
				local IndexEmojisResult = indexEmojis(Result)
				
				for _, Value in ConstantsModule.PICKER_REACTION_ORDER do
					if IndexEmojisResult.emoteIdByReactionType[Value] == nil then
						return PromiseModule.reject(`get-emoji-sets has no emote for {Value} in the reaction picker list`)
					end
				end
				return IndexEmojisResult
			end)
		end
	})
	
	local function getEmojiSets(p4) --[[ Line: 88 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: DataResolver (copy), IndexEmojisResult (upval)
		return DataResolver.getCachedItem("emoji-sets").data(p4) or IndexEmojisResult
	end
	
	return {
		getAndFetchEmojiSets = function()
			-- upvalues: DataResolver (copy)
			DataResolver.getAndFetchItem("emoji-sets")
		end,
		getReactionType = function(p4, p5)
			-- upvalues: DataResolver (copy), IndexEmojisResult (upval), getEmojiSets (copy)
			return getEmojiSets(p5).reactionTypeByEmoteId[p4]
		end,
		getEmoteId = function(p4, p5)
			-- upvalues: DataResolver (copy), IndexEmojisResult (upval), getEmojiSets (copy)
			return getEmojiSets(p5).emoteIdByReactionType[p4]
		end,
		clear = DataResolver.clear,
		dispose = DataResolver.dispose
	}
end
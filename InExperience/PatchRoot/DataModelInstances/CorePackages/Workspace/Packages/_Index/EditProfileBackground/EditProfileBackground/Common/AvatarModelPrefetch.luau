local EditProfileBackground = script:FindFirstAncestor("EditProfileBackground")
local Parent = EditProfileBackground.Parent
local PromiseModule = require(Parent.Promise)
local StandInAvatarModule = require(EditProfileBackground.Common.StandInAvatar)
local GetCharacterAppearanceInfoAsyncModule = require(EditProfileBackground.Common.getCharacterAppearanceInfoAsync)
local FFlagProfileAvatarSeamlessLoad = require(Parent.SharedFlags).FFlagProfileAvatarSeamlessLoad
local FFlagProfileAvatarStandInBodyShape = require(Parent.SharedFlags).FFlagProfileAvatarStandInBodyShape
local Players = game:GetService("Players")
local ContentProvider = if FFlagProfileAvatarSeamlessLoad then game:GetService("ContentProvider") else nil
local NewResults = {}
local t = {}
local Sequence = 0

local function evictExpiredAndOldest(ClockTime)
	-- upvalues: t (copy)
	local Count = 0
	local v1 = nil
	local Sequence = 1e999
	
	for i, value in t do
		if ClockTime - value.createdAt > 120 then
			t[i] = nil
		else
			Count += 1
			
			if value.sequence < Sequence then
				Sequence = value.sequence
				v1 = i
			end
		end
	end
	if Count >= 8 and v1 ~= nil then
		t[v1] = nil
	end
end

local function _(p1)
	-- upvalues: PromiseModule (copy), Players (copy)
	return PromiseModule.new(function(Callback1: (any) -> (), Callback: (any) -> ())
		-- upvalues: Players (upval), p1 (copy)
		local Success, Result = pcall(function()
			-- upvalues: Players (upval), p1 (upval)
			return Players:CreateHumanoidModelFromUserIdAsync(p1)
		end)
		
		if Success and Result then
			Callback1(Result)
			
			return
		else
			Callback("CharacterModelCreationFailed")
		end
	end)
end

local _ = function(p1)
	-- upvalues: PromiseModule (copy), GetCharacterAppearanceInfoAsyncModule (copy)
	return PromiseModule.new(function(Callback: (any) -> ())
		-- upvalues: GetCharacterAppearanceInfoAsyncModule (upval), p1 (copy)
		local Success, Result = pcall(GetCharacterAppearanceInfoAsyncModule, p1)
		Callback(if Success then Result else nil)
	end)
end

local function startAppearance(p1, Key)
	-- upvalues: PromiseModule (copy), GetCharacterAppearanceInfoAsyncModule (copy), StandInAvatarModule (copy)
	local NewPromise = PromiseModule.new(function(Callback: (any) -> ())
		-- upvalues: GetCharacterAppearanceInfoAsyncModule (upval), Key (copy)
		local Success, Result = pcall(GetCharacterAppearanceInfoAsyncModule, Key)
		Callback(if Success then Result else nil)
	end)
	p1.appearance = NewPromise
	p1.bodyShape = NewPromise:andThen(function(Result)
		-- upvalues: StandInAvatarModule (upval)
		return if Result then StandInAvatarModule.fromAppearance(Result) else nil
	end):catch(function()
		return nil
	end)
	NewPromise:andThen(function(Result)
		-- upvalues: p1 (copy), NewPromise (copy)
		if Result == nil and p1.appearance == NewPromise then
			p1.appearance = nil
			p1.bodyShape = nil
		end
	end)
	
	return NewPromise
end

local function getOrCreateEntry(Key)
	-- upvalues: t (copy), evictExpiredAndOldest (copy), StandInAvatarModule (copy), PromiseModule (copy), Players (copy), Sequence (ref), FFlagProfileAvatarStandInBodyShape (copy), startAppearance (copy), ContentProvider (copy)
	local ClockTime = os.clock()
	local Entry = t[Key]
	
	if Entry and ClockTime - Entry.createdAt <= 120 then
		return Entry, nil
	else
		evictExpiredAndOldest(ClockTime)
		StandInAvatarModule.prefetch()
		local NewPromise = PromiseModule.new(function(Callback1: (any) -> (), Callback: (any) -> ())
			-- upvalues: Players (upval), Key (copy)
			local Success, Result = pcall(function()
				-- upvalues: Players (upval), Key (upval)
				return Players:CreateHumanoidModelFromUserIdAsync(Key)
			end)
			
			if Success and Result then
				Callback1(Result)
				
				return
			else
				Callback("CharacterModelCreationFailed")
			end
		end)
		Sequence += 1
		local config = {
			promise = NewPromise,
			createdAt = ClockTime,
			sequence = Sequence
		}
		local StartAppearanceResult = if FFlagProfileAvatarStandInBodyShape then startAppearance(config, Key) else nil
		t[Key] = config
		task.delay(120, function()
			-- upvalues: t (upval), Key (copy), config (copy)
			if t[Key] == config then
				t[Key] = nil
			end
		end)
		NewPromise:andThen(function(Result)
			-- upvalues: ContentProvider (upval)
			task.spawn(pcall, ContentProvider.PreloadAsync, ContentProvider, { Result })
		end):catch(function()
			-- upvalues: t (upval), Key (copy), config (copy)
			if t[Key] == config then
				t[Key] = nil
			end
		end)
		
		return config, StartAppearanceResult
	end
end

local AvatarModelPrefetchModule = {
	prefetch = function(Key)
		-- upvalues: FFlagProfileAvatarSeamlessLoad (copy), getOrCreateEntry (copy), NewResults (copy), PromiseModule (copy), Players (copy)
		if FFlagProfileAvatarSeamlessLoad then
			getOrCreateEntry(Key)
			
			return
		end
		if not NewResults[Key] then
			NewResults[Key] = PromiseModule.new(function(Callback1: (any) -> (), Callback: (any) -> ())
				-- upvalues: Players (upval), Key (copy)
				local Success, Result = pcall(function()
					-- upvalues: Players (upval), Key (upval)
					return Players:CreateHumanoidModelFromUserIdAsync(Key)
				end)
				
				if Success and Result then
					Callback1(Result)
					
					return
				else
					Callback("CharacterModelCreationFailed")
				end
			end)
			
			return
		end
	end
}

function AvatarModelPrefetchModule.get(p1)
	-- upvalues: FFlagProfileAvatarSeamlessLoad (copy), getOrCreateEntry (copy), NewResults (copy), AvatarModelPrefetchModule (copy)
	if FFlagProfileAvatarSeamlessLoad then
		return getOrCreateEntry(p1).promise
	elseif NewResults[p1] then
		return NewResults[p1]
	else
		AvatarModelPrefetchModule.prefetch(p1)
		
		return NewResults[p1]
	end
end

function AvatarModelPrefetchModule.getAppearanceInfo(p1)
	-- upvalues: getOrCreateEntry (copy), startAppearance (copy)
	local OrCreateEntry, OrCreateEntry2 = getOrCreateEntry(p1)
	
	return OrCreateEntry2 or (OrCreateEntry.appearance or startAppearance(OrCreateEntry, p1))
end

function AvatarModelPrefetchModule.getBodyShapeStandIn(p1)
	-- upvalues: getOrCreateEntry (copy), PromiseModule (copy)
	return getOrCreateEntry(p1).bodyShape or PromiseModule.resolve(nil)
end

function AvatarModelPrefetchModule.clear(Key)
	-- upvalues: FFlagProfileAvatarSeamlessLoad (copy), t (copy), NewResults (copy)
	if FFlagProfileAvatarSeamlessLoad then
		t[Key] = nil
		
		return
	else
		NewResults[Key] = nil
	end
end

return AvatarModelPrefetchModule
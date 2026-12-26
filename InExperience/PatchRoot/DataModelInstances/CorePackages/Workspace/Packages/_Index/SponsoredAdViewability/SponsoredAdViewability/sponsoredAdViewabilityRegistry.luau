-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local CollectionService = game:GetService("CollectionService")
local ConstantsModule = require(script.Parent.Constants)
local _ = require(script.Parent.sponsoredAdViewabilityTypes)
local T = {}
local Count = 0

return {
	bind = function(Object, p1)
		-- upvalues: Count (ref), T (copy), ConstantsModule (copy), CollectionService (copy)
		local IsVideo = p1.mediaType == "video"
		
		if p1.mediaType ~= "image" and not IsVideo then
			return function() end
		elseif IsVideo ~= (p1.videoPlaybackStateRef ~= nil) then
			return function() end
		elseif p1.isFullscreen == true and not IsVideo then
			return function() end
		else
			Count += 1
			local Text = tostring(Count)
			T[Text] = p1
			Object:SetAttribute(ConstantsModule.ViewabilityTargetIdAttribute, Text)
			CollectionService:AddTag(Object, ConstantsModule.CandidateTag)
			
			return function()
				-- upvalues: Object (copy), ConstantsModule (upval), Text (copy), CollectionService (upval), T (upval)
				if Object:GetAttribute(ConstantsModule.ViewabilityTargetIdAttribute) == Text then
					CollectionService:RemoveTag(Object, ConstantsModule.CandidateTag)
					Object:SetAttribute(ConstantsModule.ViewabilityTargetIdAttribute, nil)
				end
				T[Text] = nil
			end
		end
	end,
	get = function(p1)
		-- upvalues: T (copy)
		return T[p1]
	end,
	_clear = function()
		-- upvalues: T (copy)
		for i in T do
			T[i] = nil
		end
	end,
	_size = function(): number
		-- upvalues: T (copy)
		local Count = 0
		
		for _ in T do
			Count += 1
		end
		return Count
	end
}
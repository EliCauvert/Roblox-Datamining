-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local TweenService = game:GetService("TweenService")
local AudioDuckingFastInts = require(script:FindFirstAncestor("MomentsCreation").Parent.MomentsCommon).Media.audioDuckingFastInts
local Meta = setmetatable({}, { __mode = "k" })

return function(Target, Volume, p1)
	-- upvalues: Meta (copy), AudioDuckingFastInts (copy), TweenService (copy)
	local Entry = Meta[Target]
	
	if Entry ~= nil then
		Entry:Cancel()
		Meta[Target] = nil
	end
	local CompressorParams = AudioDuckingFastInts.getCompressorParams()
	local Attack = if p1 then 0 elseif Volume < Target.Volume then CompressorParams.attack else CompressorParams.release
	
	if Attack <= 0 then
		Target.Volume = Volume
	else
		local Tween = TweenService:Create(Target, TweenInfo.new(Attack, Enum.EasingStyle.Linear), { Volume = Volume })
		Meta[Target] = Tween
		Tween:Play()
	end
end
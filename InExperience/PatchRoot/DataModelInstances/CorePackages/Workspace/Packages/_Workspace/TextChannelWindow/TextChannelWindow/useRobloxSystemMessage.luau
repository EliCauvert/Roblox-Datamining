-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local MessageModule = require(script.Parent.Message)
local MessageWriterContextModule = require(script.Parent.MessageWriterContext)
local UseInExperienceLocalizationFunction = require(Parent.ChatUIPrimitives).Hooks.useInExperienceLocalization

return function()
	-- upvalues: MessageWriterContextModule (copy), UseInExperienceLocalizationFunction (copy), ReactModule (copy), MessageModule (copy)
	local UseMessageWriterResult = MessageWriterContextModule.useMessageWriter()
	local UseInExperienceLocalizationResult = UseInExperienceLocalizationFunction()
	local UseResult = ReactModule.useCallback(function(p1, p2)
		-- upvalues: UseMessageWriterResult (copy), UseInExperienceLocalizationResult (copy), MessageModule (upval)
		if not UseMessageWriterResult then return end
		local UseInExperienceLocalizationResultResult = UseInExperienceLocalizationResult(p1)
		
		if UseInExperienceLocalizationResultResult == "" then
			UseInExperienceLocalizationResultResult = p2
		end
		if UseInExperienceLocalizationResultResult ~= "" then
			UseMessageWriterResult.write(MessageModule.createSystemMessage(UseInExperienceLocalizationResultResult, "Roblox.ChatDisabled.Info"))
		end
	end, {
		UseMessageWriterResult,
		UseInExperienceLocalizationResult
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseMessageWriterResult (copy)
		if UseMessageWriterResult then
			UseMessageWriterResult.remove("Roblox.ChatDisabled.Info")
		end
	end, { UseMessageWriterResult })
	
	return (ReactModule.useMemo(function()
		-- upvalues: UseResult (copy), UseResult1 (copy)
		return {
			displayRobloxSystemMessage = UseResult,
			clearAvailabilityMessage = UseResult1
		}
	end, { UseResult, UseResult1 }))
end
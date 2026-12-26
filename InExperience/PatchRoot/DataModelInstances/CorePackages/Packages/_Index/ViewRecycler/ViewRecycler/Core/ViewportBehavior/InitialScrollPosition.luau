-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local ScrollAlignmentModule = require(script:FindFirstAncestor("ViewRecycler").Core.Enums.ScrollAlignment)

local function getInitialOffset(p1, Start, Callback)
	-- upvalues: ScrollAlignmentModule (copy)
	if Start == nil or Start == ScrollAlignmentModule.Start or p1 == 0 then
		return nil
	else
		return Callback(p1, Start)
	end
end

return function()
	-- upvalues: ScrollAlignmentModule (copy)
	local Flag = false
	
	return {
		onDataSourceChange = function(p1, Start, Callback)
			-- upvalues: Flag (ref), ScrollAlignmentModule (upval)
			if Flag then
				return nil
			end
			local CallbackResult = if Start == nil or Start == ScrollAlignmentModule.Start or p1 == 0 then nil else Callback(p1, Start)
			
			if CallbackResult ~= nil then
				Flag = true
			end
			return CallbackResult
		end,
		onDataSourceReplaced = function(p1, Start, Callback)
			-- upvalues: Flag (ref), ScrollAlignmentModule (upval)
			Flag = true
			
			return (if Start == nil or Start == ScrollAlignmentModule.Start or p1 == 0 then nil else Callback(p1, Start)) or 0
		end,
		onViewportChanged = function(p1, Start, Callback)
			-- upvalues: Flag (ref), ScrollAlignmentModule (upval)
			if Flag then
				return nil
			end
			local CallbackResult = if Start == nil or Start == ScrollAlignmentModule.Start or p1 == 0 then nil else Callback(p1, Start)
			
			if CallbackResult ~= nil or Start == nil or Start == ScrollAlignmentModule.Start then
				Flag = true
			end
			return CallbackResult
		end
	}
end
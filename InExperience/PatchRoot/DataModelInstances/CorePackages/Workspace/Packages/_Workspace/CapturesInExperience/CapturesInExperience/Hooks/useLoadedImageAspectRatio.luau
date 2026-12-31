local ReactModule = require(script.Parent.Parent.Parent.React)

return {
	getAspectRatio = function(Vector)
		return if Vector.X > 0 and Vector.Y > 0 then Vector.X / Vector.Y else nil
	end,
	useLoadedImageAspectRatio = function(p1)
		-- upvalues: ReactModule (copy)
		local UseRefResult = ReactModule.useRef(nil)
		local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(nil)
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult (copy), p1 (copy), UseBindingResult2 (copy)
			local Current = UseRefResult.current
			
			if not p1 or Current == nil then return end
			local function update()
				-- upvalues: UseBindingResult2 (upval), Current (copy)
				local ContentImageSize = Current.ContentImageSize
				UseBindingResult2(if ContentImageSize.X > 0 and ContentImageSize.Y > 0 then ContentImageSize.X / ContentImageSize.Y else nil)
			end
			
			Current:SetEnableContentImageSizeChangedEvents(true)
			local Connection = Current:GetPropertyChangedSignal("ContentImageSize"):Connect(update)
			local ContentImageSize = Current.ContentImageSize
			UseBindingResult2(if ContentImageSize.X > 0 and ContentImageSize.Y > 0 then ContentImageSize.X / ContentImageSize.Y else nil)
			
			return function()
				-- upvalues: Connection (copy)
				Connection:Disconnect()
			end
		end, { p1 })
		
		return { imageRef = UseRefResult, aspectRatio = UseBindingResult }
	end
}
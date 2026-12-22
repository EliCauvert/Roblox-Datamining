return function(TimeLength)
	local BindableEvent = Instance.new("BindableEvent")
	local BindableEvent1 = Instance.new("BindableEvent")
	local BindableEvent2 = Instance.new("BindableEvent")
	local BindableEvent3 = Instance.new("BindableEvent")
	local BindableEvent4 = Instance.new("BindableEvent")
	
	return {
		Video = "",
		Volume = 1,
		Playing = false,
		Looped = false,
		IsLoaded = false,
		TimePosition = 0,
		TimeLength = TimeLength,
		Loaded = BindableEvent.Event,
		Ended = BindableEvent1.Event,
		DidLoop = BindableEvent2.Event,
		Played = BindableEvent3.Event,
		Paused = BindableEvent4.Event,
		Play = function(p1)
			-- upvalues: BindableEvent3 (copy)
			p1.Playing = true
			BindableEvent3:Fire()
		end,
		Pause = function(p1)
			-- upvalues: BindableEvent4 (copy)
			p1.Playing = false
			BindableEvent4:Fire()
		end,
		load = function(p1)
			-- upvalues: BindableEvent (copy)
			p1.IsLoaded = true
			BindableEvent:Fire()
		end,
		finish = function(p1)
			-- upvalues: BindableEvent2 (copy), BindableEvent1 (copy)
			p1.TimePosition = 0
			
			if p1.Looped then
				BindableEvent2:Fire()
				
				return
			else
				p1.Playing = false
				BindableEvent1:Fire()
			end
		end
	}
end
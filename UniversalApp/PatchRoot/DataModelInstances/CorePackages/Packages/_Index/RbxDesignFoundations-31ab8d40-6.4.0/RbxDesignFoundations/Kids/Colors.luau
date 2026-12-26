-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.6ms ]]

return {
	Dark = function()
		return {
			ActionAlert = {
				Background = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(235, 121, 115) }
			},
			ActionEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionLink = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionOverMedia = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) }
			},
			ActionSoftEmphasis = {
				Background = { Transparency = 0.6, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(235, 241, 255) }
			},
			ActionStandard = {
				Background = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionSubEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) }
			},
			ActionSubtle = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 0, Color3 = Color3.fromRGB(213, 215, 221) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionUtility = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			Common = {
				Backdrop = { Transparency = 0.25, Color3 = Color3.fromRGB(10, 10, 14) },
				HeavyDivider = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				NavigationBar = { Transparency = 0, Color3 = Color3.fromRGB(0, 19, 87) },
				Scrim = { Transparency = 0.25, Color3 = Color3.fromRGB(10, 10, 14) },
				Shadow = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				Shimmer = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(208, 217, 251)
				}
			},
			Content = {
				Default = { Transparency = 0, Color3 = Color3.fromRGB(213, 215, 221) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Link = { Transparency = 0, Color3 = Color3.fromRGB(112, 160, 255) },
				Muted = { Transparency = 0, Color3 = Color3.fromRGB(188, 190, 200) }
			},
			None = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
			OverMedia = {
				OverMedia_0 = { Transparency = 0.08, Color3 = Color3.fromRGB(0, 19, 87) },
				OverMedia_100 = { Transparency = 0.08, Color3 = Color3.fromRGB(0, 23, 107) },
				OverMedia_200 = { Transparency = 0.08, Color3 = Color3.fromRGB(1, 27, 121) },
				OverMedia_300 = { Transparency = 0.08, Color3 = Color3.fromRGB(2, 32, 141) }
			},
			Selection = {
				End = { Transparency = 0, Color3 = Color3.fromRGB(255, 255, 255) },
				Start = { Transparency = 0, Color3 = Color3.fromRGB(255, 255, 255) }
			},
			Shift = {
				Shift_100 = {
					Transparency = 0.96,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Shift_200 = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Shift_300 = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Shift_400 = {
					Transparency = 0.84,
					Color3 = Color3.fromRGB(208, 217, 251)
				}
			},
			State = {
				Hover = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Idle = { Transparency = 1, Color3 = Color3.fromRGB(255, 255, 255) },
				Press = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(208, 217, 251)
				}
			},
			Stroke = {
				Default = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Emphasis = {
					Transparency = 0.84,
					Color3 = Color3.fromRGB(208, 217, 251)
				},
				Muted = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(208, 217, 251)
				}
			},
			Surface = {
				Surface_0 = { Transparency = 0, Color3 = Color3.fromRGB(0, 19, 87) },
				Surface_100 = { Transparency = 0, Color3 = Color3.fromRGB(0, 23, 107) },
				Surface_200 = { Transparency = 0, Color3 = Color3.fromRGB(1, 27, 121) },
				Surface_300 = { Transparency = 0, Color3 = Color3.fromRGB(2, 32, 141) }
			},
			System = {
				Alert = { Transparency = 0, Color3 = Color3.fromRGB(223, 40, 31) },
				Contrast = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Neutral = { Transparency = 0, Color3 = Color3.fromRGB(188, 190, 200) },
				Success = { Transparency = 0, Color3 = Color3.fromRGB(57, 197, 130) },
				Warning = { Transparency = 0, Color3 = Color3.fromRGB(242, 186, 42) }
			}
		}
	end,
	Light = function()
		return {
			ActionAlert = {
				Background = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(12, 23, 111)
				},
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(131, 15, 7) }
			},
			ActionEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionLink = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(25, 26, 31) }
			},
			ActionOverMedia = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(25, 26, 31) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionSoftEmphasis = {
				Background = { Transparency = 0.7, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(0, 20, 92) }
			},
			ActionStandard = {
				Background = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(12, 23, 111)
				},
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(25, 26, 31) }
			},
			ActionSubEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionSubtle = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 0, Color3 = Color3.fromRGB(73, 77, 90) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(32, 34, 39) }
			},
			ActionUtility = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(25, 26, 31) }
			},
			Common = {
				Backdrop = { Transparency = 0.5, Color3 = Color3.fromRGB(10, 10, 14) },
				HeavyDivider = {
					Transparency = 0.96,
					Color3 = Color3.fromRGB(12, 23, 111)
				},
				NavigationBar = { Transparency = 0, Color3 = Color3.fromRGB(204, 221, 255) },
				Scrim = { Transparency = 0.5, Color3 = Color3.fromRGB(10, 10, 14) },
				Shadow = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				Shimmer = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(12, 23, 111)
				}
			},
			Content = {
				Default = { Transparency = 0, Color3 = Color3.fromRGB(53, 55, 65) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(25, 26, 31) },
				Link = { Transparency = 0, Color3 = Color3.fromRGB(0, 45, 214) },
				Muted = { Transparency = 0, Color3 = Color3.fromRGB(73, 77, 90) }
			},
			None = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
			OverMedia = {
				OverMedia_0 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(204, 221, 255)
				},
				OverMedia_100 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(185, 207, 255)
				},
				OverMedia_200 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(204, 221, 255)
				},
				OverMedia_300 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(185, 207, 255)
				}
			},
			Selection = {
				End = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Start = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) }
			},
			Shift = {
				Shift_100 = {
					Transparency = 0.96,
					Color3 = Color3.fromRGB(12, 23, 111)
				},
				Shift_200 = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(12, 23, 111)
				},
				Shift_300 = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(12, 23, 111)
				},
				Shift_400 = {
					Transparency = 0.84,
					Color3 = Color3.fromRGB(12, 23, 111)
				}
			},
			State = {
				Hover = { Transparency = 0.92, Color3 = Color3.fromRGB(27, 37, 75) },
				Idle = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Press = { Transparency = 0.88, Color3 = Color3.fromRGB(27, 37, 75) }
			},
			Stroke = {
				Default = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(12, 23, 111)
				},
				Emphasis = {
					Transparency = 0.84,
					Color3 = Color3.fromRGB(12, 23, 111)
				},
				Muted = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(12, 23, 111)
				}
			},
			Surface = {
				Surface_0 = { Transparency = 0, Color3 = Color3.fromRGB(204, 221, 255) },
				Surface_100 = { Transparency = 0, Color3 = Color3.fromRGB(185, 207, 255) },
				Surface_200 = { Transparency = 0, Color3 = Color3.fromRGB(204, 221, 255) },
				Surface_300 = { Transparency = 0, Color3 = Color3.fromRGB(185, 207, 255) }
			},
			System = {
				Alert = { Transparency = 0, Color3 = Color3.fromRGB(197, 18, 10) },
				Contrast = { Transparency = 0, Color3 = Color3.fromRGB(25, 26, 31) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Neutral = { Transparency = 0, Color3 = Color3.fromRGB(53, 55, 65) },
				Success = { Transparency = 0, Color3 = Color3.fromRGB(2, 114, 64) },
				Warning = { Transparency = 0, Color3 = Color3.fromRGB(129, 93, 0) }
			}
		}
	end
}
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

return function(Scale: number)
	return {
		Typography = {
			Title = {
				LineHeight = 1.032,
				LetterSpacing = -0.01,
				Font = Enum.Font.BuilderSansBold,
				FontSize = 35.28 * Scale
			},
			Header = {
				LineHeight = 0.952,
				LetterSpacing = -0.01,
				Font = Enum.Font.BuilderSansBold,
				FontSize = 25.2 * Scale
			},
			Subheader = {
				LineHeight = 1.111,
				LetterSpacing = 0,
				Font = Enum.Font.BuilderSansBold,
				FontSize = 20.16 * Scale
			},
			Body = {
				LineHeight = 1.111,
				LetterSpacing = 0,
				Font = Enum.Font.BuilderSans,
				FontSize = 20.16 * Scale
			},
			CaptionHeader = {
				LineHeight = 1.032,
				LetterSpacing = 0.01,
				Font = Enum.Font.BuilderSansMedium,
				FontSize = 15.12 * Scale
			},
			CaptionBody = {
				LineHeight = 1.032,
				LetterSpacing = 0,
				Font = Enum.Font.BuilderSans,
				FontSize = 15.12 * Scale
			},
			Footer = {
				LineHeight = 1.111,
				LetterSpacing = 0.01,
				Font = Enum.Font.BuilderSansMedium,
				FontSize = 12.6 * Scale
			}
		},
		Color = {
			Background = {
				Default = {
					Transparency = 0,
					Color3 = Color3.new(0.94902, 0.95686, 0.96078)
				},
				Contrast = {
					Transparency = 0,
					Color3 = Color3.new(0.87059, 0.88235, 0.8902)
				},
				Muted = {
					Transparency = 0,
					Color3 = Color3.new(0.78039, 0.79608, 0.80784)
				},
				OnHover = { Transparency = 0.9, Color3 = Color3.new(0, 0, 0) },
				OnPress = { Transparency = 0.9, Color3 = Color3.new(0, 0, 0) }
			},
			BackgroundUi = {
				Default = { Transparency = 0, Color3 = Color3.new(1, 1, 1) },
				Contrast = { Transparency = 0.1, Color3 = Color3.new(1, 1, 1) }
			},
			Ui = {
				Default = {
					Transparency = 0,
					Color3 = Color3.new(0.74118, 0.7451, 0.7451)
				},
				Muted = { Transparency = 0.9, Color3 = Color3.new(0, 0, 0) },
				Emphasis = { Transparency = 0.7, Color3 = Color3.new(0, 0, 0) }
			},
			Text = {
				Default = {
					Transparency = 0,
					Color3 = Color3.new(0.37647, 0.38039, 0.38431)
				},
				Muted = { Transparency = 0.4, Color3 = Color3.new(0, 0, 0) },
				Emphasis = {
					Transparency = 0,
					Color3 = Color3.new(0.22353, 0.23137, 0.23922)
				},
				Link = {
					Transparency = 0,
					Color3 = Color3.new(0.32157, 0.67843, 0.95686)
				},
				Inverse = { Transparency = 0, Color3 = Color3.new(1, 1, 1) }
			},
			Icon = {
				Default = { Transparency = 0.4, Color3 = Color3.new(0, 0, 0) },
				Emphasis = {
					Transparency = 0,
					Color3 = Color3.new(0.22353, 0.23137, 0.23922)
				},
				OnHover = {
					Transparency = 0,
					Color3 = Color3.new(0.22353, 0.23137, 0.23922)
				}
			},
			Action = {
				Primary = {
					Background = {
						Transparency = 0,
						Color3 = Color3.new(0.22353, 0.23137, 0.23922)
					},
					Border = { Transparency = 1, Color3 = Color3.new(0, 0, 0) },
					Content = { Transparency = 0, Color3 = Color3.new(1, 1, 1) }
				},
				PrimaryBrand = {
					Background = {
						Transparency = 0,
						Color3 = Color3.new(0, 0.70588, 0.42745)
					},
					Border = { Transparency = 1, Color3 = Color3.new(0, 0, 0) },
					Content = { Transparency = 0, Color3 = Color3.new(1, 1, 1) }
				},
				Secondary = {
					Background = { Transparency = 1, Color3 = Color3.new(0, 0, 0) },
					Border = {
						Transparency = 0,
						Color3 = Color3.new(0.39608, 0.4, 0.40784)
					},
					Content = {
						Transparency = 0,
						Color3 = Color3.new(0.22353, 0.23137, 0.23922)
					}
				},
				Alert = {
					Background = { Transparency = 1, Color3 = Color3.new(0, 0, 0) },
					Border = {
						Transparency = 0,
						Color3 = Color3.new(0.96863, 0.29412, 0.32157)
					},
					Content = {
						Transparency = 0,
						Color3 = Color3.new(0.96863, 0.29412, 0.32157)
					}
				},
				Subtle = {
					Background = { Transparency = 1, Color3 = Color3.new(0, 0, 0) },
					Border = { Transparency = 1, Color3 = Color3.new(0, 0, 0) },
					Content = {
						Transparency = 0,
						Color3 = Color3.new(0.22353, 0.23137, 0.23922)
					}
				}
			},
			State = {
				Standard = {
					Default = { Transparency = 1, Color3 = Color3.new(0, 0, 0) },
					Hover = { Transparency = 0.88, Color3 = Color3.new(0, 0, 0) },
					Pressed = { Transparency = 0.8, Color3 = Color3.new(0, 0, 0) }
				},
				Lighten = {
					Default = { Transparency = 1, Color3 = Color3.new(0, 0, 0) },
					Hover = { Transparency = 0.88, Color3 = Color3.new(1, 1, 1) },
					Pressed = { Transparency = 0.8, Color3 = Color3.new(1, 1, 1) }
				},
				Inverse = {
					Default = { Transparency = 1, Color3 = Color3.new(0, 0, 0) },
					Hover = { Transparency = 0.88, Color3 = Color3.new(1, 1, 1) },
					Pressed = { Transparency = 0.8, Color3 = Color3.new(1, 1, 1) }
				},
				Darken = {
					Default = { Transparency = 1, Color3 = Color3.new(0, 0, 0) },
					Hover = { Transparency = 0.88, Color3 = Color3.new(0, 0, 0) },
					Pressed = { Transparency = 0.8, Color3 = Color3.new(0, 0, 0) }
				}
			},
			Focus = {
				Start = {
					Transparency = 0,
					Color3 = Color3.new(0.74118, 0.7451, 0.7451)
				},
				End = {
					Transparency = 0,
					Color3 = Color3.new(0.74118, 0.7451, 0.7451)
				},
				Gradient = {
					Transparency = 0,
					Color3 = Color3.new(0.74118, 0.7451, 0.7451)
				}
			},
			Common = {
				Divider = {
					Transparency = 0.8,
					Color3 = Color3.new(0.22353, 0.23137, 0.23922)
				},
				Overlay = { Transparency = 0.7, Color3 = Color3.new(0, 0, 0) },
				DropShadow = { Transparency = 0.7, Color3 = Color3.new(0, 0, 0) },
				NavigationBar = { Transparency = 0, Color3 = Color3.new(1, 1, 1) },
				Badge = {
					Transparency = 0,
					Color3 = Color3.new(0.22353, 0.23137, 0.23922)
				},
				BadgeContent = { Transparency = 0, Color3 = Color3.new(1, 1, 1) },
				Placeholder = { Transparency = 0.9, Color3 = Color3.new(0, 0, 0) },
				Online = {
					Transparency = 0,
					Color3 = Color3.new(0, 0.70588, 0.42745)
				},
				Offline = { Transparency = 0.5, Color3 = Color3.new(0, 0, 0) },
				Alert = {
					Transparency = 0,
					Color3 = Color3.new(0.96863, 0.29412, 0.32157)
				},
				Success = {
					Transparency = 0,
					Color3 = Color3.new(0, 0.70588, 0.42745)
				}
			}
		},
		Radius = {
			None = 0,
			Circle = 9999,
			Small = 4 * Scale,
			Medium = 8 * Scale,
			Large = 12 * Scale,
			XLarge = 16 * Scale
		},
		Icon = {
			Size = {
				Small = 16 * Scale,
				Medium = 36 * Scale,
				Large = 48 * Scale,
				XLarge = 96 * Scale,
				XxLarge = 192 * Scale
			}
		},
		Stroke = { Input = 1 * Scale, Focus = 2 * Scale },
		Offset = { Focus = { Inset = 0, Standard = 6 * Scale } },
		Opacity = {
			State = {
				Lighten = { Hover = 0.88, Pressed = 0.8 },
				Darken = { Hover = 0.88, Pressed = 0.8 }
			}
		}
	}
end
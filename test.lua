-- Made by samet
-- Join for high quality UI Commissions
-- https://discord.gg/VhvTd5HV8d
-- @joestar._3

local getgenv = type(getgenv) == "function" and getgenv or function() return _G end
local Library do 
    local Workspace = game:GetService("Workspace")
    local UserInputService = game:GetService("UserInputService")
    local Players = game:GetService("Players")
    local HttpService = game:GetService("HttpService")
    local RunService = game:GetService("RunService")
    local GuiService = game:GetService("GuiService")
    local CoreGui = cloneref and cloneref(game:GetService("CoreGui")) or game:GetService("CoreGui")
    local TweenService = game:GetService("TweenService")
    local Lighting = game:GetService("Lighting")

    gethui = gethui or function()
        return CoreGui
    end

    local LocalPlayer = Players.LocalPlayer
    local Camera = Workspace.CurrentCamera
    local Mouse = LocalPlayer:GetMouse()

    local FromRGB = Color3.fromRGB
    local FromHSV = Color3.fromHSV
    local FromHex = Color3.fromHex

    local RGBSequence = ColorSequence.new
    local RGBSequenceKeypoint = ColorSequenceKeypoint.new
    local NumSequence = NumberSequence.new
    local NumSequenceKeypoint = NumberSequenceKeypoint.new

    local UDim2New = UDim2.new
    local UDimNew = UDim.new
    local UDim2FromOffset = UDim2.fromOffset
    local Vector2New = Vector2.new
    local Vector3New = Vector3.new

    local MathClamp = math.clamp
    local MathMax = math.max
    local MathFloor = math.floor
    local MathAbs = math.abs
    local MathSin = math.sin

    local TableInsert = table.insert
    local TableFind = table.find
    local TableRemove = table.remove
    local TableConcat = table.concat
    local TableClone = table.clone
    local TableUnpack = table.unpack

    local StringFormat = string.format
    local StringFind = string.find
    local StringGSub = string.gsub
    local StringLower = string.lower
    local StringLen = string.len

    local InstanceNew = Instance.new

    local RectNew = Rect.new

    local shortestEdge = Camera and math.min(Camera.ViewportSize.X, Camera.ViewportSize.Y)
    local IsMobile = UserInputService.TouchEnabled
        or (shortestEdge and shortestEdge > 0 and shortestEdge < 600 and not UserInputService.KeyboardEnabled)

    Library = {
        Build = "responsive-window-20261130.1",
        Theme =  { },

        MenuKeybind = tostring(Enum.KeyCode.RightControl), 

        Flags = { },

        Tween = {
            Time = 0.3,
            Style = Enum.EasingStyle.Quad,
            Direction = Enum.EasingDirection.Out
        },

        FadeSpeed = 0.2,

        Folders = {
            Directory = "Samuraa1Hub",
            Configs = "Samuraa1Hub/Configs",
            Assets = "Samuraa1Hub/Assets",
        },

        -- Ignore below
        Pages = { },
        Sections = { },

        Connections = { },
        Threads = { },

        ThemeMap = { },
        ThemeItems = { },

        OpenFrames = { },

        SetFlags = { },

        BlurInstances = {},
        KeybindRows = {},
        -- flag name -> { Update, ... }; keybind list status stays in sync with Toggle:Set
        KeybindFlagListeners = {},
        Anonymous = false,
        _anonBinds = {},

        UnnamedConnections = 0,
        UnnamedFlags = 0,

        Holder = nil,
        NotifHolder = nil,
        UnusedHolder = nil,

        Font = nil
    }

    Library.__index = Library
    Library.Sections.__index = Library.Sections
    Library.Pages.__index = Library.Pages

    local Keys = {
        ["Unknown"]           = "Unknown",
        ["Backspace"]         = "Back",
        ["Tab"]               = "Tab",
        ["Clear"]             = "Clear",
        ["Return"]            = "Return",
        ["Pause"]             = "Pause",
        ["Escape"]            = "Escape",
        ["Space"]             = "Space",
        ["QuotedDouble"]      = '"',
        ["Hash"]              = "#",
        ["Dollar"]            = "$",
        ["Percent"]           = "%",
        ["Ampersand"]         = "&",
        ["Quote"]             = "'",
        ["LeftParenthesis"]   = "(",
        ["RightParenthesis"]  = " )",
        ["Asterisk"]          = "*",
        ["Plus"]              = "+",
        ["Comma"]             = ",",
        ["Minus"]             = "-",
        ["Period"]            = ".",
        ["Slash"]             = "`",
        ["Three"]             = "3",
        ["Seven"]             = "7",
        ["Eight"]             = "8",
        ["Colon"]             = ":",
        ["Semicolon"]         = ";",
        ["LessThan"]          = "<",
        ["GreaterThan"]       = ">",
        ["Question"]          = "?",
        ["Equals"]            = "=",
        ["At"]                = "@",
        ["LeftBracket"]       = "LeftBracket",
        ["RightBracket"]      = "RightBracked",
        ["BackSlash"]         = "BackSlash",
        ["Caret"]             = "^",
        ["Underscore"]        = "_",
        ["Backquote"]         = "`",
        ["LeftCurly"]         = "{",
        ["Pipe"]              = "|",
        ["RightCurly"]        = "}",
        ["Tilde"]             = "~",
        ["Delete"]            = "Delete",
        ["End"]               = "End",
        ["KeypadZero"]        = "Keypad0",
        ["KeypadOne"]         = "Keypad1",
        ["KeypadTwo"]         = "Keypad2",
        ["KeypadThree"]       = "Keypad3",
        ["KeypadFour"]        = "Keypad4",
        ["KeypadFive"]        = "Keypad5",
        ["KeypadSix"]         = "Keypad6",
        ["KeypadSeven"]       = "Keypad7",
        ["KeypadEight"]       = "Keypad8",
        ["KeypadNine"]        = "Keypad9",
        ["KeypadPeriod"]      = "KeypadP",
        ["KeypadDivide"]      = "KeypadD",
        ["KeypadMultiply"]    = "KeypadM",
        ["KeypadMinus"]       = "KeypadM",
        ["KeypadPlus"]        = "KeypadP",
        ["KeypadEnter"]       = "KeypadE",
        ["KeypadEquals"]      = "KeypadE",
        ["Insert"]            = "Insert",
        ["Home"]              = "Home",
        ["PageUp"]            = "PageUp",
        ["PageDown"]          = "PageDown",
        ["RightShift"]        = "RightShift",
        ["LeftShift"]         = "LeftShift",
        ["RightControl"]      = "RightControl",
        ["LeftControl"]       = "LeftControl",
        ["LeftAlt"]           = "LeftAlt",
        ["RightAlt"]          = "RightAlt"
    }

    local Themes = {
        ["Preset"] = {
            ["Background 2"] = FromRGB(10, 10, 12),      -- Very dark gray
            ["Background"] = FromRGB(12, 12, 14),        -- Main near-black background
            ["Text"] = FromRGB(235, 235, 235),           -- Slightly dimmed light text
            ["Outline"] = FromRGB(25, 25, 28),           -- Subtle outline, almost invisible
            ["Section Top"] = FromRGB(28, 27, 31),       -- Dark section header
            ["Section Background"] = FromRGB(10, 10, 12),-- Deep black section background
            ["Section Background 2"] = FromRGB(14, 14, 16),-- Alternate section, minimal difference
            ["Accent"] = FromRGB(100, 149, 255),        -- Blue preset (default hub look)
            ["AccentGradient"] = FromRGB(70, 110, 200),  -- Blue gradient pair
            ["Element"] = FromRGB(16, 16, 18)            -- Deep gray for UI elements
        }
    }

    Library.Theme = TableClone(Themes["Preset"])
    Library.PresetTheme = TableClone(Themes["Preset"])
    Library._themeName = "Default"
    Library._themeFull = false
    Library._themeEffect = nil
    Library._winter = { on = false, flakes = {} }

    local function AccentPalette(r, g, b, r2, g2, b2)
        return {
            Accent = FromRGB(r, g, b),
            AccentGradient = FromRGB(r2, g2, b2),
        }
    end

    Library.Palettes = {
        Default = AccentPalette(100, 149, 255, 70, 110, 200),
        Blue = AccentPalette(100, 149, 255, 70, 110, 200),
        Dark = AccentPalette(130, 130, 145, 80, 80, 95),
        Purple = AccentPalette(160, 100, 255, 120, 70, 200),
        Cyan = AccentPalette(60, 200, 230, 40, 160, 190),
        Green = AccentPalette(80, 200, 120, 60, 160, 90),
        Red = AccentPalette(220, 80, 80, 180, 50, 50),
        Orange = AccentPalette(255, 160, 50, 220, 120, 30),
        Pink = AccentPalette(255, 100, 180, 200, 60, 140),
        Flame = AccentPalette(255, 90, 40, 255, 200, 60),
        Ice = AccentPalette(180, 230, 255, 100, 180, 255),
        Gold = AccentPalette(255, 215, 100, 200, 150, 50),
        Rose = AccentPalette(255, 120, 150, 200, 60, 120),
        Mint = AccentPalette(100, 220, 190, 50, 160, 140),
        Lavender = AccentPalette(190, 160, 255, 130, 100, 220),
        Ocean = AccentPalette(40, 140, 220, 20, 80, 160),
        Crimson = AccentPalette(190, 40, 70, 120, 16, 36),
        Amber = AccentPalette(255, 176, 40, 210, 120, 20),
        Lime = AccentPalette(170, 230, 60, 90, 170, 30),
        Magenta = AccentPalette(230, 70, 180, 150, 30, 120),
        Teal = AccentPalette(40, 190, 170, 20, 120, 110),
        Indigo = AccentPalette(90, 90, 220, 50, 50, 150),
        Sunset = AccentPalette(255, 110, 70, 180, 60, 140),
        Emerald = AccentPalette(40, 190, 110, 16, 120, 70),
        Sakura = AccentPalette(255, 160, 190, 220, 90, 140),
        Midnight = AccentPalette(120, 140, 255, 40, 50, 90),
        Toxic = AccentPalette(180, 255, 60, 80, 180, 20),
        Coral = AccentPalette(255, 120, 100, 200, 70, 70),
        Violet = AccentPalette(140, 80, 255, 80, 40, 180),
        Arctic = AccentPalette(200, 245, 255, 80, 170, 210),
        Cherry = AccentPalette(220, 50, 90, 140, 20, 50),
        Neon = AccentPalette(80, 255, 200, 40, 140, 255),
        Copper = AccentPalette(210, 130, 70, 140, 70, 30),
        Peach = AccentPalette(255, 180, 140, 230, 120, 90),
        Sky = AccentPalette(120, 190, 255, 60, 130, 220),
        Wine = AccentPalette(160, 50, 80, 90, 20, 40),
        Aqua = AccentPalette(70, 230, 220, 30, 150, 170),
        Grape = AccentPalette(150, 80, 200, 90, 40, 140),
        Winter = {
            Full = true,
            Effect = "Winter",
            ["Background"] = FromRGB(14, 25, 42),
            ["Background 2"] = FromRGB(10, 19, 32),
            ["Text"] = FromRGB(237, 247, 255),
            ["Outline"] = FromRGB(68, 101, 134),
            ["Section Top"] = FromRGB(31, 56, 83),
            ["Section Background"] = FromRGB(17, 31, 51),
            ["Section Background 2"] = FromRGB(22, 40, 64),
            ["Accent"] = FromRGB(152, 218, 255),
            ["AccentGradient"] = FromRGB(250, 204, 131),
            ["Element"] = FromRGB(37, 58, 85),
        },
    }

    setmetatable(Library.Palettes, {
        __index = function(palettes, name)
            if name == "New Year" then return rawget(palettes, "Winter") end
        end,
    })

    Library.ListPaletteNames = function(self)
        local list = {}
        for name in self.Palettes do
            TableInsert(list, name)
        end
        table.sort(list)
        for i, name in ipairs(list) do
            if name == "Default" then
                TableRemove(list, i)
                TableInsert(list, 1, "Default")
                break
            end
        end
        return list
    end

    -- Folders
    for Index, Value in Library.Folders do 
        if not isfolder(Value) then
            makefolder(Value)
        end
    end

    -- Tweening
    local Tween = { } do
        Tween.__index = Tween

        Tween.Create = function(self, Item, Info, Goal, IsRawItem)
            if not Item then return setmetatable({}, Tween) end
            local ok, inst = pcall(function() return IsRawItem and Item or Item.Instance end)
            if not ok or not inst then return setmetatable({}, Tween) end
            Item = inst

            if not Library then return setmetatable({}, Tween) end
            Info = Info or TweenInfo.new(Library.Tween.Time, Library.Tween.Style, Library.Tween.Direction)

            local tweenObj
            local ok2 = pcall(function()
                tweenObj = TweenService:Create(Item, Info, Goal)
            end)
            if not ok2 or not tweenObj then return setmetatable({}, Tween) end

            local NewTween = {
                Tween = tweenObj,
                Info = Info,
                Goal = Goal,
                Item = Item
            }

            NewTween.Tween:Play()

            setmetatable(NewTween, Tween)

            return NewTween
        end

        Tween.GetProperty = function(self, Item)
            Item = Item or self.Item 

            if Item:IsA("Frame") then
                return { "BackgroundTransparency" }
            elseif Item:IsA("TextLabel") or Item:IsA("TextButton") then
                return { "TextTransparency", "BackgroundTransparency" }
            elseif Item:IsA("ImageLabel") or Item:IsA("ImageButton") then
                return { "BackgroundTransparency", "ImageTransparency" }
            elseif Item:IsA("ScrollingFrame") then
                return { "BackgroundTransparency", "ScrollBarImageTransparency" }
            elseif Item:IsA("TextBox") then
                return { "TextTransparency", "BackgroundTransparency" }
            elseif Item:IsA("UIStroke") then 
                return { "Transparency" }
            end
        end

        Tween.FadeItem = function(self, Item, Property, Visibility, Speed)
            local Item = Item or self.Item 

            local OldTransparency = Item[Property]
            Item[Property] = Visibility and 1 or OldTransparency

            local NewTween = Tween:Create(Item, TweenInfo.new(Speed or Library.Tween.Time, Library.Tween.Style, Library.Tween.Direction), {
                [Property] = Visibility and OldTransparency or 1
            }, true)

            if not Visibility and NewTween.Tween then
                NewTween.Tween.Completed:Once(function(state)
                    if state ~= Enum.PlaybackState.Completed then return end
                    task.wait()
                    if Item.Parent then Item[Property] = OldTransparency end
                end)
            end

            return NewTween
        end

        Tween.Get = function(self)
            if not self.Tween then 
                return
            end

            return self.Tween, self.Info, self.Goal
        end

        Tween.Pause = function(self)
            if not self.Tween then 
                return
            end

            self.Tween:Pause()
        end

        Tween.Play = function(self)
            if not self.Tween then 
                return
            end

            self.Tween:Play()
        end

        Tween.Clean = function(self)
            if not self.Tween then 
                return
            end

            Tween:Pause()
            self = nil
        end
    end

    local dragTweenInfo = TweenInfo.new(0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    local function positionTween(gui)
        local active, target
        local function stop()
            if active then
                active:Cancel()
                active:Destroy()
                active, target = nil, nil
            end
        end
        Library:OnUnload(stop)
        return function(position)
            if target == position then return end
            stop()
            target = position
            active = TweenService:Create(gui, dragTweenInfo, { Position = position })
            active:Play()
        end, stop
    end

    -- Instances
    local Instances = { } do
        Instances.__index = Instances

        Instances.Create = function(self, Class, Properties)
            local NewItem = {
                Instance = InstanceNew(Class),
                Properties = Properties,
                Class = Class
            }

            setmetatable(NewItem, Instances)

            for Property, Value in NewItem.Properties do
                NewItem.Instance[Property] = Value
            end

            return NewItem
        end

        Instances.FadeItem = function(self, Visibility, Speed)
            local Item = self.Instance

            if Visibility == true then 
                Item.Visible = true
            end

            local Descendants = Item:GetDescendants()
            TableInsert(Descendants, Item)

            local NewTween

            for Index, Value in Descendants do 
                local TransparencyProperty = Tween:GetProperty(Value)

                if not TransparencyProperty then 
                    continue
                end

                if type(TransparencyProperty) == "table" then 
                    for _, Property in TransparencyProperty do 
                        NewTween = Tween:FadeItem(Value, Property, not Visibility, Speed)
                    end
                else
                    NewTween = Tween:FadeItem(Value, TransparencyProperty, not Visibility, Speed)
                end
            end
        end

        Instances.AddToTheme = function(self, Properties)
            if not self.Instance then 
                return
            end

            Library:AddToTheme(self, Properties)
        end

        Instances.ChangeItemTheme = function(self, Properties)
            if not self.Instance then 
                return
            end

            Library:ChangeItemTheme(self, Properties)
        end

        Instances.Connect = function(self, Event, Callback, Name)
            if not self.Instance then 
                return
            end

            if not self.Instance[Event] then 
                return
            end

            if Event == "Activated" then
                return Library:Connect(self.Instance.Activated, function(input, ...)
                    if input and Library._tooltipHoldInput == input then return end
                    Callback(input, ...)
                end, Name)
            end
            return Library:Connect(self.Instance[Event], Callback, Name)
        end

        Instances.Tween = function(self, Info, Goal)
            if not self.Instance then 
                return
            end

            return Tween:Create(self, Info, Goal)
        end

        Instances.Disconnect = function(self, Name)
            if not self.Instance then 
                return
            end

            return Library:Disconnect(Name)
        end

        Instances.Clean = function(self)
            if not self.Instance then 
                return
            end

            self.Instance:Destroy()
            self = nil
        end

        Instances.MakeDraggable = function(self)
            if not self.Instance then 
                return
            end
        
            local Gui = self.Instance
            local Dragging = false 
            local GrabScreenOffset = nil

            local function setPositionFromAbsolute(targetAbsX, targetAbsY)
                local parent = Gui.Parent
                if not parent then return end
                local pap = parent.AbsolutePosition
                local psz = parent.AbsoluteSize
                local gs = Gui.AbsoluteSize
                local ap = Gui.AnchorPoint
                local nx = MathClamp(targetAbsX, pap.X, pap.X + MathMax(0, psz.X - gs.X))
                local ny = MathClamp(targetAbsY, pap.Y, pap.Y + MathMax(0, psz.Y - gs.Y))
                Gui.Position = UDim2FromOffset(nx - pap.X + ap.X * gs.X, ny - pap.Y + ap.Y * gs.Y)
            end
        
            local InputChanged
        
            self:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    Dragging = true
                    local mouse = UserInputService:GetMouseLocation()
                    local ap = Gui.AbsolutePosition
                    GrabScreenOffset = Vector2.new(mouse.X - ap.X, mouse.Y - ap.Y)

                    if InputChanged then 
                        return
                    end
        
                    InputChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            Dragging = false
                            GrabScreenOffset = nil
                            InputChanged:Disconnect()
                            InputChanged = nil
                        end
                    end)
                end
            end)
        
            Library:Connect(UserInputService.InputChanged, function(Input)
                if not Dragging or not GrabScreenOffset then return end
                if Input.UserInputType ~= Enum.UserInputType.MouseMovement and Input.UserInputType ~= Enum.UserInputType.Touch then return end
                local mouse = UserInputService:GetMouseLocation()
                setPositionFromAbsolute(mouse.X - GrabScreenOffset.X, mouse.Y - GrabScreenOffset.Y)
            end)
        
            return Dragging
        end

        Instances.MakeDraggableTween = function(self)
            local Gui = self.Instance
            if not Gui then return end
            local move, stop = positionTween(Gui)
            local grab, grabOffset

            self:Connect("InputBegan", function(Input)
                local kind = Input.UserInputType
                if grab or (kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch) then return end
                stop()
                grab = Input
                grabOffset = Vector2New(Input.Position.X, Input.Position.Y) - Gui.AbsolutePosition
            end)

            Library:Connect(UserInputService.InputChanged, function(Input)
                if not grab or not Gui.Visible then return end
                if grab.UserInputType == Enum.UserInputType.Touch then
                    if Input ~= grab then return end
                elseif Input.UserInputType ~= Enum.UserInputType.MouseMovement then
                    return
                end
                local parent = Gui.Parent
                if not parent then return end
                local want = Vector2New(Input.Position.X, Input.Position.Y) - grabOffset - parent.AbsolutePosition
                local psz = parent.AbsoluteSize
                local gs = Gui.AbsoluteSize
                local ap = Gui.AnchorPoint
                local x = MathClamp(want.X, 0, MathMax(0, psz.X - gs.X))
                local y = MathClamp(want.Y, 0, MathMax(0, psz.Y - gs.Y))
                move(UDim2FromOffset(x + ap.X * gs.X, y + ap.Y * gs.Y))
            end)
            Library:Connect(UserInputService.InputEnded, function(Input)
                if grab and (Input == grab or (grab.UserInputType == Enum.UserInputType.MouseButton1
                    and Input.UserInputType == Enum.UserInputType.MouseButton1)) then
                    grab = nil
                end
            end)
            Library:Connect(UserInputService.WindowFocusReleased, function()
                grab = nil
            end)
        end

        Instances.MakeResizeable = function(self, minimum, maximum, scale, corner, onBegin)
            local gui = self.Instance
            local resize
            Instances:Create("UISizeConstraint", { Parent = gui, MinSize = minimum, MaxSize = maximum })

            local function stopResize()
                if not resize then return end
                if resize.edge then resize.edge.BackgroundTransparency = 1 end
                resize = nil
            end

            local function bindHandle(handle, horizontal, vertical, showEdge)
                handle:Connect("InputBegan", function(input)
                    if resize or input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
                    if not onBegin() then return end
                    local size, bounds = gui.Size, gui.Parent.AbsoluteSize
                    local width = bounds.X * size.X.Scale + size.X.Offset
                    local height = bounds.Y * size.Y.Scale + size.Y.Offset
                    resize = {
                        mouse = UserInputService:GetMouseLocation(),
                        size = size,
                        position = gui.Position,
                        rawWidth = width,
                        rawHeight = height,
                        width = MathClamp(width, minimum.X, maximum.X),
                        height = MathClamp(height, minimum.Y, maximum.Y),
                        horizontal = horizontal,
                        vertical = vertical,
                        edge = showEdge and handle.Instance or nil,
                    }
                    if resize.edge then resize.edge.BackgroundTransparency = 0 end
                end)
            end

            local thickness = 3
            local function addEdge(position, size, horizontal, vertical)
                local edge = Instances:Create("TextButton", {
                    Parent = gui,
                    Position = position,
                    Size = size,
                    BackgroundTransparency = 1,
                    Text = "",
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    ZIndex = 99998,
                })
                edge:AddToTheme({ BackgroundColor3 = "Accent" })
                bindHandle(edge, horizontal, vertical, true)
            end

            addEdge(UDim2FromOffset(0, 0), UDim2New(0, thickness, 1, 0), -1, 0)
            addEdge(UDim2New(1, -thickness, 0, 0), UDim2New(0, thickness, 1, 0), 1, 0)
            addEdge(UDim2FromOffset(0, 0), UDim2New(1, 0, 0, thickness), 0, -1)
            addEdge(UDim2New(0, 0, 1, -thickness), UDim2New(1, 0, 0, thickness), 0, 1)
            bindHandle(corner, 1, 1, false)

            Library:Connect(UserInputService.InputChanged, function(input)
                if not resize or input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
                local factor = scale.Scale
                local delta = (UserInputService:GetMouseLocation() - resize.mouse) / factor
                local horizontal, vertical = resize.horizontal, resize.vertical
                local width = MathClamp(resize.width + delta.X * horizontal, minimum.X, maximum.X)
                local height = MathClamp(resize.height + delta.Y * vertical, minimum.Y, maximum.Y)
                local dw, dh = width - resize.width, height - resize.height
                local anchor = gui.AnchorPoint
                gui.Size = resize.size + UDim2FromOffset(
                    dw == 0 and 0 or width - resize.rawWidth,
                    dh == 0 and 0 or height - resize.rawHeight
                )
                gui.Position = resize.position + UDim2FromOffset(
                    dw * factor * (anchor.X - (horizontal < 0 and 1 or 0)),
                    dh * factor * (anchor.Y - (vertical < 0 and 1 or 0))
                )
            end)
            Library:Connect(UserInputService.InputEnded, function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then stopResize() end
            end)
            Library:Connect(UserInputService.WindowFocusReleased, stopResize)
            Library:Connect(scale:GetPropertyChangedSignal("Scale"), stopResize)
            Library:Connect(gui.Parent:GetPropertyChangedSignal("AbsoluteSize"), stopResize)
            return stopResize
        end

        Instances.OnHover = function(self, Function)
            if not self.Instance then 
                return
            end
            
            return Library:Connect(self.Instance.MouseEnter, Function)
        end

        Instances.OnHoverLeave = function(self, Function)
            if not self.Instance then 
                return
            end
            
            return Library:Connect(self.Instance.MouseLeave, Function)
        end
    end

    -- Custom font
    local CustomFont = { } do
        function CustomFont:New(Name, Weight, Style, Data)
            if not isfile(Data.Id) then 
                writefile(Data.Id, game:HttpGet(Data.Url))
            end

            local Data = {
                name = Name,
                faces = {
                    {
                        name = Name,
                        weight = Weight,
                        style = Style,
                        assetId = getcustomasset(Data.Id)
                    }
                }
            }

            writefile(`{Library.Folders.Assets}/{Name}.font`, HttpService:JSONEncode(Data))
            return getcustomasset(`{Library.Folders.Assets}/{Name}.font`)
        end

        local FontId = "rbxassetid://12187365364"
        local Thin = Font.new(FontId, Enum.FontWeight.Thin, Enum.FontStyle.Normal)
        local ExtraLight = Font.new(FontId, Enum.FontWeight.ExtraLight, Enum.FontStyle.Normal)
        local SemiBold = Font.new(FontId, Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
        local Medium = Font.new(FontId, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
        local Regular = Font.new(FontId, Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        local Light = Font.new(FontId, Enum.FontWeight.Light, Enum.FontStyle.Normal)
        local Bold = Font.new(FontId, Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        local ExtraBold = Font.new(FontId, Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)

        Library.Fonts = {
            ["ExtraBold"] = ExtraBold,
            ["Bold"] = Bold,
            ["SemiBold"] = SemiBold,
            ["Medium"] = Medium,
            ["Regular"] = Regular,
            ["Light"] = Light,
            ["ExtraLight"] = ExtraLight,
            ["Thin"] = Thin,
        }

        Library.Font = Light

        local families = {
            ["Builder Sans"] = "BuilderSans",
            ["Source Sans Pro"] = "SourceSansPro",
            ["Roboto"] = "Roboto",
            ["Roboto Condensed"] = "RobotoCondensed",
            ["Nunito"] = "Nunito",
            ["Montserrat"] = "Montserrat",
            ["Ubuntu"] = "Ubuntu",
            ["Arimo"] = "Arimo",
            ["Merriweather"] = "Merriweather",
            ["Roboto Mono"] = "RobotoMono",
        }
        local originalFonts = Library.Fonts
        Library.FontFamilyNames = {
            "Original", "Builder Sans", "Source Sans Pro", "Roboto", "Roboto Condensed",
            "Nunito", "Montserrat", "Ubuntu", "Arimo", "Merriweather", "Roboto Mono",
        }

        function Library:SetFont(family, weight)
            if not originalFonts[weight] then return end
            if family ~= self.FontFamily then
                local name = families[family]
                if name then
                    self.Fonts = {}
                    for style, face in originalFonts do
                        self.Fonts[style] = Font.fromName(name, face.Weight, face.Style)
                    end
                elseif family == "Original" then
                    self.Fonts = originalFonts
                else
                    return
                end
                self.FontFamily = family
            end
            self.Font = self.Fonts[weight]
            self:UpdateText()
        end
    end

    -- Icons via Molto (https://molto.pages.dev/). Plain names use Lucide.
    -- Other packs: "tabler:moon", "ph:house", "material:home", "solar:bolt".
    do
        local IconModule
        pcall(function()
            IconModule = loadstring(game:HttpGet("https://molto.pages.dev/source.lua"))()
        end)
        if type(IconModule) ~= "table" or type(IconModule.GetAsset) ~= "function" then
            IconModule = nil
        end

        local ProviderIds = {
            lucide = "lucide",
            tabler = "tabler",
            heroicons = "heroicons",
            ph = "phosphor",
            phosphor = "phosphor",
            fluent = "fluent",
            ["fluent-ui"] = "fluent",
            fluentui = "fluent",
            solar = "solar",
            material = "material",
            ["material-symbols"] = "material",
            materialsymbols = "material",
        }

        local function SplitIcon(Spec)
            local colon = StringFind(Spec, ":", 1, true)
            local slash = StringFind(Spec, "/", 1, true)
            local sep = colon
            if slash and (not sep or slash < sep) then
                sep = slash
            end
            if not sep or sep <= 1 then
                return Spec, "lucide"
            end
            local left = StringLower(string.sub(Spec, 1, sep - 1))
            local id = ProviderIds[left]
            if not id then
                return Spec, "lucide"
            end
            local name = string.sub(Spec, sep + 1)
            if name == "" then
                return Spec, "lucide"
            end
            return name, id
        end

        Library.GetIcon = function(self, IconName, Provider)
            if not IconModule or type(IconName) ~= "string" or IconName == "" then
                return nil
            end
            local name, provider = IconName, Provider
            if type(provider) ~= "string" or provider == "" then
                name, provider = SplitIcon(IconName)
            else
                provider = ProviderIds[StringLower(provider)] or provider
            end
            local ok, icon = pcall(IconModule.GetAsset, name, provider)
            if ok and type(icon) == "table" and icon.Url then
                return icon
            end
            return nil
        end

        -- Resolves any icon spec → (url, rectOffset, rectSize)
        Library.ResolveIcon = function(self, Icon)
            if not Icon then return nil, nil, nil end

            if type(Icon) == "table" then
                return Icon.Url, Icon.ImageRectOffset or Vector2New(0, 0), Icon.ImageRectSize or Vector2New(0, 0)
            end

            if tonumber(Icon) then
                return "rbxassetid://" .. tostring(Icon), Vector2New(0, 0), Vector2New(0, 0)
            end

            if type(Icon) == "string" then
                if StringFind(Icon, "rbxassetid://") or StringFind(Icon, "http") then
                    return Icon, Vector2New(0, 0), Vector2New(0, 0)
                end

                local name, provider = SplitIcon(Icon)
                local iconData = Library:GetIcon(name, provider)
                if not iconData and provider == "lucide" then
                    local stripped = StringGSub(name, "%-2$", "")
                    if stripped ~= name then
                        iconData = Library:GetIcon(stripped, provider)
                    end
                    if not iconData and StringFind(name, "bar-chart", 1, true) then
                        iconData = Library:GetIcon("bar-chart", provider)
                    end
                end
                if iconData then
                    return iconData.Url, iconData.ImageRectOffset or Vector2New(0, 0), iconData.ImageRectSize or Vector2New(0, 0)
                end

                if tonumber(Icon) then
                    return "rbxassetid://" .. Icon, Vector2New(0, 0), Vector2New(0, 0)
                end

                return nil, nil, nil
            end

            return nil, nil, nil
        end

        -- Applies icon to a Roblox ImageLabel/ImageButton instance (raw Instance, not wrapper)
        Library.SetIcon = function(self, ImageLabel, Icon)
            local url, offset, size = Library:ResolveIcon(Icon)
            if url then
                ImageLabel.Image = url
                if offset then ImageLabel.ImageRectOffset = offset end
                if size and size.X > 0 then
                    ImageLabel.ImageRectSize = size
                else
                    ImageLabel.ImageRectOffset = Vector2New(0, 0)
                    ImageLabel.ImageRectSize = Vector2New(0, 0)
                end
            end
        end
    end

    Library.BindAnonymous = function(self, Callback)
        if type(Callback) ~= "function" then
            return
        end
        TableInsert(self._anonBinds, Callback)
        pcall(Callback, self.Anonymous == true)
    end

    Library.SetAnonymous = function(self, Enabled)
        self.Anonymous = Enabled and true or false
        for _, Callback in self._anonBinds do
            pcall(Callback, self.Anonymous)
        end
    end

    local playerGui = IsMobile and (LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 3))
    local uiParent = playerGui or gethui()
    Library.Holder = Instances:Create("ScreenGui", {
        Parent = uiParent,
        Name = "\0",
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets,
        DisplayOrder = 80,
        ResetOnSpawn = false
    })

    Library.UnusedHolder = Instances:Create("ScreenGui", {
        Parent = uiParent,
        Name = "\0",
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        Enabled = false,
        ResetOnSpawn = false
    })

    Library.NotifHolder  = Instances:Create("Frame", {
        Parent = Library.Holder.Instance,
        Name = "\0",
        BackgroundTransparency = 1,
        Size = UDim2New(0, 0, 1, 0),
        BorderColor3 = FromRGB(0, 0, 0),
        BorderSizePixel = 0,
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = FromRGB(255, 255, 255)
    })
    
    Instances:Create("UIListLayout", {
        Parent = Library.NotifHolder.Instance,
        Name = "\0",
        Padding = UDimNew(0, 12),
        SortOrder = Enum.SortOrder.LayoutOrder
    })
    
    Instances:Create("UIPadding", {
        Parent = Library.NotifHolder.Instance,
        Name = "\0",
        PaddingTop = UDimNew(0, 12),
        PaddingBottom = UDimNew(0, 12),
        PaddingRight = UDimNew(0, 12),
        PaddingLeft = UDimNew(0, 12)
    })    

    Library._unloadCallbacks = {}
    Library.OnUnload = function(self, callback)
        if type(callback) == "function" and not self._unloaded then
            table.insert(self._unloadCallbacks, callback)
        end
    end

    Library.Unload = function(self)
        if self._unloaded then return end
        self._unloaded = true
        if self._whatsNew then self._whatsNew.Destroy() end
        if self._changelog then self._changelog.Destroy() end
        for i = #self._unloadCallbacks, 1, -1 do pcall(self._unloadCallbacks[i]) end
        table.clear(self._unloadCallbacks)
        if self.SetWinter then pcall(self.SetWinter, self, false) end
        for _, entry in ipairs(self.Connections) do
            if entry.Connection then pcall(entry.Connection.Disconnect, entry.Connection) end
        end
        table.clear(self.Connections)

        local running = coroutine.running()
        for _, thread in ipairs(self.Threads) do
            if thread ~= running then pcall(task.cancel, thread) end
        end
        table.clear(self.Threads)

        if self.SetCustomCursor then pcall(self.SetCustomCursor, self, false) end
        if Library.CursorConn then pcall(function() Library.CursorConn:Disconnect() end) end

        if Library.BlurInstances then
            for _, blur in ipairs(Library.BlurInstances) do
                pcall(function()
                    if typeof(blur) == "Instance" then blur:Destroy() end
                end)
            end
            table.clear(Library.BlurInstances)
        end

        if self.Holder then 
            self.Holder:Clean()
        end
        if self.UnusedHolder then self.UnusedHolder:Clean() end

        if Library.CursorScreenGui then pcall(function() Library.CursorScreenGui:Destroy() end) end
        if Library.CursorGui then pcall(function() Library.CursorGui:Destroy() end) end
        if Library.TooltipGui then Library.TooltipGui:Clean() end
        if Library.KeybindRows then table.clear(Library.KeybindRows) end
        if Library.KeybindFlagListeners then table.clear(Library.KeybindFlagListeners) end
        table.clear(self.ThemeItems)
        table.clear(self.ThemeMap)
        table.clear(self.OpenFrames)

        Library = nil 
        if getgenv().Library == self then getgenv().Library = nil end
    end

    Library._NotifyKeybindFlagListeners = function(flag)
        if not flag or not Library.KeybindFlagListeners then
            return
        end
        local t = Library.KeybindFlagListeners[flag]
        if not t then
            return
        end
        for _, fn in ipairs(t) do
            pcall(fn)
        end
    end

    Library.SetKeybindRowsVisible = function(self, visible)
        Library.Flags.ShowKeybindRows = visible
        if not Library.KeybindRows then return end
        for _, row in ipairs(Library.KeybindRows) do
            if row and typeof(row) == "Instance" then
                pcall(function() row.Visible = visible end)
            end
        end
    end

    Library.GetImage = function(self, Image)
        local ImageData = self.Images[Image]

        if not ImageData then 
            return
        end

        return getcustomasset(self.Folders.Assets .. "/" .. ImageData[1])
    end

    Library.Round = function(self, Number, Float)
        local Multiplier = 1 / (Float or 1)
        return MathFloor(Number * Multiplier) / Multiplier
    end

    Library.Thread = function(self, Function)
        if self._unloaded then return nil end
        local thread = coroutine.create(function()
            local ok, err = pcall(Function)
            local index = table.find(self.Threads, coroutine.running())
            if index then table.remove(self.Threads, index) end
            if not ok then warn(err) end
        end)
        TableInsert(self.Threads, thread)
        coroutine.resume(thread)
        return thread
    end
    
    Library.SafeCall = function(self, Function, ...)
        local Arguements = { ... }
        local Success, Result = pcall(Function, TableUnpack(Arguements))

        if not Success then
            warn(Result)
            return false
        end

        return Success
    end

    Library.Connect = function(self, Event, Callback, Name)
        if self._unloaded then return nil end
        Name = Name or StringFormat("connection_number_%s_%s", self.UnnamedConnections + 1, HttpService:GenerateGUID(false))
        local ok, connection = pcall(function() return Event:Connect(Callback) end)
        if not ok then return nil end
        local NewConnection = {
            Event = Event,
            Callback = Callback,
            Name = Name,
            Connection = connection
        }

        TableInsert(self.Connections, NewConnection)
        return NewConnection
    end

    Library.Disconnect = function(self, Name)
        for index, Connection in ipairs(self.Connections) do
            if Connection.Name == Name then
                if Connection.Connection then Connection.Connection:Disconnect() end
                table.remove(self.Connections, index)
                return
            end
        end
    end

    Library.NextFlag = function(self)
        local FlagNumber = self.UnnamedFlags + 1
        return StringFormat("flag_number_%s_%s", FlagNumber, HttpService:GenerateGUID(false))
    end

    Library.AddToTheme = function(self, Item, Properties)
        Item = Item.Instance or Item 

        local ThemeData = {
            Item = Item,
            Properties = Properties,
        }

        for Property, Value in ThemeData.Properties do
            if type(Value) == "string" then
                Item[Property] = self.Theme[Value]
            else
                Item[Property] = Value()
            end
        end

        TableInsert(self.ThemeItems, ThemeData)
        self.ThemeMap[Item] = ThemeData
    end

	Library.ToRich = function(self, Text, Color)
		return `<font color="rgb({MathFloor(Color.R * 255)}, {MathFloor(Color.G * 255)}, {MathFloor(Color.B * 255)})">{Text}</font>`
	end

    local function FlagIgnored(Name)
        if type(Name) ~= "string" then
            return true
        end
        if string.sub(Name, 1, 1) == "_" then
            return true
        end
        return Name == "ConfigsList" or Name == "ConfigsName" or Name == "LibraryTheme"
    end

    local function SanitizeFlag(Value, Depth)
        if Depth > 8 or Value == nil then
            return nil
        end
        local Kind = typeof(Value)
        if Kind == "boolean" or Kind == "number" or Kind == "string" then
            return Value
        end
        if Kind == "Color3" then
            return { _type = "Color3", r = Value.R, g = Value.G, b = Value.B }
        end
        if Kind == "EnumItem" then
            return tostring(Value)
        end
        if Kind ~= "table" then
            return nil
        end
        if Value.Key ~= nil then
            return {
                Key = tostring(Value.Key),
                Mode = Value.Mode,
                Toggled = Value.Toggled and true or false,
            }
        end
        if Value.HexValue or typeof(Value.Color) == "Color3" or type(Value.Color) == "string" then
            local Hex = Value.HexValue
            if typeof(Value.Color) == "Color3" then
                Hex = Value.Color:ToHex()
            elseif type(Value.Color) == "string" then
                Hex = Value.Color
            end
            Hex = tostring(Hex or "FFFFFF"):gsub("#", "")
            return { Color = "#" .. Hex, Alpha = tonumber(Value.Alpha) or 0 }
        end
        local Out = {}
        for Key, Child in Value do
            if type(Key) == "string" or type(Key) == "number" then
                local Packed = SanitizeFlag(Child, Depth + 1)
                if Packed ~= nil then
                    Out[Key] = Packed
                end
            end
        end
        return Out
    end

    Library.GetConfig = function(self)
        local Config = {}

        for Flag in self.SetFlags do
            if FlagIgnored(Flag) then
                continue
            end
            local Ok, Packed = pcall(SanitizeFlag, self.Flags[Flag], 0)
            if Ok and Packed ~= nil then
                Config[Flag] = Packed
            end
        end

        local Theme = {}
        for Key, Color in self.Theme do
            if typeof(Color) == "Color3" then
                Theme[Key] = "#" .. Color:ToHex()
            end
        end
        Config.__theme = Theme
        Config.__effect = self._themeEffect or ""
        Config.__themeName = self._themeName or "Default"

        local Ok, Encoded = pcall(function()
            return HttpService:JSONEncode(Config)
        end)
        if not Ok or type(Encoded) ~= "string" then
            return nil
        end
        return Encoded
    end

    Library.LoadConfig = function(self, Config)
        local Ok, Decoded = pcall(function()
            return HttpService:JSONDecode(Config)
        end)
        if not Ok or type(Decoded) ~= "table" then
            return false, "Failed to parse config"
        end

        for Index, Value in Decoded do
            if FlagIgnored(Index) then
                continue
            end
            local SetFunction = self.SetFlags[Index]
            if not SetFunction then
                continue
            end
            pcall(function()
                if type(Value) == "table" and Value._type == "Color3" then
                    SetFunction(Color3.new(Value.r or 1, Value.g or 1, Value.b or 1))
                elseif type(Value) == "table" and Value.Key then
                    SetFunction(Value)
                elseif type(Value) == "table" and Value.Color then
                    SetFunction(Value.Color, Value.Alpha)
                else
                    SetFunction(Value)
                end
            end)
        end

        if type(Decoded.__theme) == "table" then
            local Palette = {
                Full = true,
                Effect = Decoded.__effect ~= "" and Decoded.__effect or nil,
            }
            for Key, Hex in Decoded.__theme do
                if type(Hex) == "string" then
                    local Parsed
                    pcall(function()
                        Parsed = FromHex(Hex)
                    end)
                    if typeof(Parsed) == "Color3" then
                        Palette[Key] = Parsed
                    end
                end
            end
            self:ApplyPalette(Palette, Decoded.__themeName)
        elseif type(Decoded.__themeName) == "string" and self.Palettes and self.Palettes[Decoded.__themeName] then
            self:ApplyPalette(self.Palettes[Decoded.__themeName], Decoded.__themeName)
        end

        return true
    end

    Library.ConfigDisplayToFile = function(self, name)
        if not name or name == "" then return nil end
        name = tostring(name):gsub("^%s+", ""):gsub("%s+$", "")
        if name == "" or name:find('[%c/\\:*?"<>|]') or name:find("%.%.") then return nil end
        if StringLower(name:sub(-5)) == ".json" then
            return name
        end
        return name .. ".json"
    end

    Library.DeleteConfig = function(self, Config)
        local fn = Library:ConfigDisplayToFile(Config)
        if not fn then return end
        local p = Library.Folders.Configs .. "/" .. fn
        pcall(function()
            if isfile(p) then delfile(p) end
        end)
    end

    Library.RefreshConfigsList = function(self, Element)
        if not Element or not Element.Refresh then return end
        local List = {}
        if not isfolder(Library.Folders.Configs) then
            pcall(function() makefolder(Library.Folders.Configs) end)
        end
        local ok, files = pcall(function()
            return listfiles(Library.Folders.Configs)
        end)
        if ok and files then
            for _, path in ipairs(files) do
                local base = string.match(path, "([^/\\]+)$")
                if base and StringLower(base:sub(-5)) == ".json" then
                    local disp = base:sub(1, -6)
                    if disp ~= "" then
                        TableInsert(List, disp)
                    end
                end
            end
        end
        table.sort(List)
        Element:Refresh(List)
    end

    Library.ChangeItemTheme = function(self, Item, Properties)
        Item = Item.Instance or Item

        if not self.ThemeMap[Item] then 
            return
        end

        self.ThemeMap[Item].Properties = Properties
        self.ThemeMap[Item] = self.ThemeMap[Item]
    end

    Library.ChangeTheme = function(self, Theme, Color)
        self.Theme[Theme] = Color

        for _, Item in self.ThemeItems do
            for Property, Value in Item.Properties do
                if type(Value) == "string" and Value == Theme then
                    Item.Item[Property] = Color
                elseif type(Value) == "function" then
                    Item.Item[Property] = Value()
                end
            end
        end
    end

    local function winterPiece(parent, x, y, width, height, color, rotation)
        local piece = InstanceNew("Frame")
        piece.AnchorPoint = Vector2New(0.5, 0.5)
        piece.Position = UDim2New(x, 0, y, 0)
        piece.Size = UDim2New(width, 0, height, 0)
        piece.BackgroundColor3 = color
        piece.BorderSizePixel = 0
        piece.Rotation = rotation or 0
        piece.Interactable = false
        piece.ZIndex = parent.ZIndex
        piece.Parent = parent
        return piece
    end

    local function winterTree(tree)
        local pieces = {}
        local evergreen = FromRGB(72, 194, 149)
        local frosted = FromRGB(158, 234, 217)
        for row, width in ipairs({ 2, 4, 6, 7, 10, 13 }) do
            pieces[#pieces + 1] = winterPiece(tree, 0.5, (2 * row + 1) / 16, width / 16, 2 / 16,
                row % 2 == 0 and evergreen or frosted)
        end
        pieces[#pieces + 1] = winterPiece(tree, 0.5, 15 / 16, 3 / 16, 2 / 16, FromRGB(222, 166, 110))
        return pieces
    end

    local function winterSnowflake(parent)
        local pieces = {}
        local ice = FromRGB(199, 235, 255)
        local function line(x1, y1, x2, y2, thickness)
            local dx, dy = x2 - x1, y2 - y1
            pieces[#pieces + 1] = winterPiece(parent, (x1 + x2) / 2, (y1 + y2) / 2,
                math.sqrt(dx * dx + dy * dy), thickness, ice, math.deg(math.atan2(dy, dx)))
        end
        for axis = 0, 5 do
            local angle = -math.pi / 2 + axis * math.pi / 3
            local x, y = math.cos(angle), math.sin(angle)
            if axis < 3 then
                line(0.5 - x * 0.44, 0.5 - y * 0.44, 0.5 + x * 0.44, 0.5 + y * 0.44, 0.07)
            end
            for side = -1, 1, 2 do
                line(0.5 + x * 0.34, 0.5 + y * 0.34,
                    0.5 + x * 0.22 - y * 0.13 * side, 0.5 + y * 0.22 + x * 0.13 * side, 0.065)
            end
        end
        return pieces
    end

    local function winterSnowman(parent)
        local snow = FromRGB(230, 246, 255)
        local coal = FromRGB(35, 57, 82)
        local head = winterPiece(parent, 0.5, 0.36, 0.38, 0.38, snow)
        local body = winterPiece(parent, 0.5, 0.72, 0.54, 0.54, snow)
        for _, ball in { head, body } do
            local round = InstanceNew("UICorner")
            round.CornerRadius = UDimNew(0.5, 0)
            round.Parent = ball
        end
        return {
            head, body,
            winterPiece(parent, 0.5, 0.11, 0.28, 0.18, coal),
            winterPiece(parent, 0.5, 0.19, 0.44, 0.08, coal),
            winterPiece(parent, 0.42, 0.32, 0.07, 0.07, coal),
            winterPiece(parent, 0.56, 0.32, 0.07, 0.07, coal),
            winterPiece(parent, 0.55, 0.41, 0.15, 0.06, FromRGB(246, 165, 92), 12),
            winterPiece(parent, 0.5, 0.51, 0.42, 0.09, FromRGB(226, 100, 119)),
            winterPiece(parent, 0.63, 0.62, 0.09, 0.20, FromRGB(226, 100, 119), -18),
            winterPiece(parent, 0.5, 0.71, 0.07, 0.07, coal),
            winterPiece(parent, 0.5, 0.84, 0.07, 0.07, coal),
        }
    end

    Library.SetWinter = function(self, enabled)
        local state = self._winter
        if not enabled then
            state.on = false
            if state.conn then state.conn:Disconnect(); state.conn = nil end
            if state.layer then state.layer:Destroy(); state.layer = nil end
            table.clear(state.flakes)
            if self.MainWindow and self.MainWindow.UpdateWinterTitle then self.MainWindow:UpdateWinterTitle() end
            return
        end

        local main = self.MainFrame and self.MainFrame.Instance
        if not main then state.on = true; return end
        if state.layer and state.layer.Parent == main and state.conn then return end
        self:SetWinter(false)
        state.on = true
        if self.MainWindow and self.MainWindow.UpdateWinterTitle then self.MainWindow:UpdateWinterTitle() end

        local layer = InstanceNew("Frame")
        layer.Name = "WinterDecorations"
        layer.Size = UDim2New(1, 0, 1, 0)
        layer.BackgroundTransparency = 1
        layer.ClipsDescendants = true
        layer.Active = false
        layer.Interactable = false
        layer.ZIndex = 30
        layer.Parent = main
        state.layer = layer

        local trim = InstanceNew("Frame")
        trim.Name = "WinterTrim"
        trim.Size = UDim2New(1, 0, 0, 2)
        trim.BorderSizePixel = 0
        trim.BackgroundColor3 = FromRGB(255, 255, 255)
        trim.BackgroundTransparency = 0.2
        trim.Interactable = false
        trim.ZIndex = 31
        trim.Parent = layer
        local gradient = InstanceNew("UIGradient")
        gradient.Color = RGBSequence{
            RGBSequenceKeypoint(0, FromRGB(92, 159, 220)),
            RGBSequenceKeypoint(0.37, FromRGB(218, 245, 255)),
            RGBSequenceKeypoint(0.77, FromRGB(255, 213, 149)),
            RGBSequenceKeypoint(1, FromRGB(108, 161, 219)),
        }
        gradient.Transparency = NumberSequence.new{
            NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.16),
            NumberSequenceKeypoint.new(0.88, 0.16), NumberSequenceKeypoint.new(1, 1),
        }
        gradient.Parent = trim

        local spawnIn = 0
        local motifIndex = 1
        local motifs = {
            { name = "Snowflake", draw = winterSnowflake, min = 12, max = 20 },
            { name = "WinterTree", draw = winterTree, min = 15, max = 22 },
            { name = "Snowflake", draw = winterSnowflake, min = 11, max = 18 },
            { name = "Snowman", draw = winterSnowman, min = 20, max = 26 },
        }
        local maxFlakes = IsMobile and 8 or 16
        local uiScale = main:FindFirstChildOfClass("UIScale")
        state.conn = RunService.Heartbeat:Connect(function(dt)
            if not layer.Parent then self:SetWinter(false); return end
            if not main.Visible then return end
            local bounds = layer.AbsoluteSize
            if bounds.X < 8 or bounds.Y < 8 then return end
            local height = bounds.Y / (uiScale and uiScale.Scale or 1)

            spawnIn -= dt
            if spawnIn <= 0 and #state.flakes < maxFlakes then
                spawnIn = IsMobile and 0.8 or 0.48
                local motif = motifs[motifIndex]
                motifIndex = motifIndex % #motifs + 1
                local particle = InstanceNew("Frame")
                local size = math.random(motif.min, motif.max)
                local opacity = math.random(22, 38) / 100
                particle.Name = motif.name
                particle.AnchorPoint = Vector2New(0.5, 0)
                particle.BackgroundTransparency = 1
                particle.Size = UDim2FromOffset(size, size)
                particle.Interactable = false
                particle.ZIndex = 31
                local pieces = motif.draw(particle)
                for _, piece in ipairs(pieces) do piece.BackgroundTransparency = 1 end
                particle.Parent = layer
                table.insert(state.flakes, {
                    object = particle, pieces = pieces, x = math.random(),
                    y = -size, size = size, speed = math.random(19, 38),
                    phase = math.random() * 2 * math.pi, opacity = opacity,
                })
            end

            for i = #state.flakes, 1, -1 do
                local flake = state.flakes[i]
                flake.y += flake.speed * dt
                flake.phase += dt
                flake.object.Position = UDim2New(flake.x, MathSin(flake.phase) * 10, 0, flake.y)
                local transparency = 1 - flake.opacity * MathClamp(math.min(flake.y + flake.size, height - flake.y + flake.size) / 65, 0, 1)
                if transparency ~= flake.transparency then
                    flake.transparency = transparency
                    for _, piece in ipairs(flake.pieces) do piece.BackgroundTransparency = transparency end
                end
                flake.object.Rotation = MathSin(flake.phase) * 20
                if flake.y > height + flake.size then
                    flake.object:Destroy()
                    table.remove(state.flakes, i)
                end
            end
        end)
    end

    Library.ApplyPalette = function(self, Palette, Name)
        if type(Palette) ~= "table" or self._applyingPalette then
            return
        end
        if Name == "New Year" and Palette.Effect == "Winter" then Name = "Winter" end
        self._applyingPalette = true

        local Full = Palette.Full and true or false
        if Full or self._themeFull then
            for Key, Color in self.PresetTheme do
                if typeof(Color) == "Color3" then
                    self:ChangeTheme(Key, Color)
                end
            end
        end
        for Key, Color in Palette do
            if typeof(Color) == "Color3" then
                self:ChangeTheme(Key, Color)
            end
        end

        self._themeFull = Full
        self._themeEffect = Palette.Effect
        if type(Name) == "string" and Name ~= "" then
            self._themeName = Name
        end
        self:SetWinter(Palette.Effect == "Winter")

        self._suppressThemeUi = true
        pcall(function()
            if self.SetFlags.LibraryTheme and self._themeName then
                self.SetFlags.LibraryTheme(self._themeName)
            end
            if self.SetFlags.AccentColor and self.Theme.Accent then
                self.SetFlags.AccentColor(self.Theme.Accent)
            end
            if self.SetFlags.AccentGradientColor and self.Theme.AccentGradient then
                self.SetFlags.AccentGradientColor(self.Theme.AccentGradient)
            end
        end)
        self._suppressThemeUi = false
        self._applyingPalette = false
    end

    Library.IsPointOverFrame = function(self, Frame, point)
        local frame = Frame.Instance
        if not frame or not frame.Visible then return false end
        local origin, size = frame.AbsolutePosition, frame.AbsoluteSize
        return point.X >= origin.X and point.X <= origin.X + size.X
            and point.Y >= origin.Y and point.Y <= origin.Y + size.Y
    end

    Library.IsMouseOverFrame = function(self, Frame)
        return self:IsPointOverFrame(Frame, Vector2New(Mouse.X, Mouse.Y))
    end

    Library.PositionPopup = function(self, popup, anchor)
        local holder = self.Holder.Instance
        local bounds, size = holder.AbsoluteSize, popup.AbsoluteSize
        local origin = anchor.AbsolutePosition - holder.AbsolutePosition
        local below = origin.Y + anchor.AbsoluteSize.Y + 5
        local above = origin.Y - size.Y - 5
        local y = below + size.Y > bounds.Y - 6 and above or below
        local pivot = popup.AnchorPoint * size
        popup.Position = UDim2FromOffset(
            MathClamp(origin.X, 6, math.max(6, bounds.X - size.X - 6)) + pivot.X,
            MathClamp(y, 6, math.max(6, bounds.Y - size.Y - 6)) + pivot.Y
        )
    end

    do
        local TooltipPadX = 10
        local TooltipVisible = false
        local touchTip
        local touchPosition

        local TooltipGui = Instances:Create("ScreenGui", {
            Parent = uiParent,
            Name = "\0",
            ZIndexBehavior = Enum.ZIndexBehavior.Global,
            DisplayOrder = 9998,
            ResetOnSpawn = false,
            IgnoreGuiInset = true
        })
        Library.TooltipGui = TooltipGui

        local TooltipFrame = Instances:Create("Frame", {
            Parent = TooltipGui.Instance,
            Name = "\0",
            BackgroundColor3 = FromRGB(20, 19, 23),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2New(0, 0, 0, 26),
            AutomaticSize = Enum.AutomaticSize.X,
            ZIndex = 9999,
            Visible = false
        })

        Instances:Create("UICorner", {
            Parent = TooltipFrame.Instance,
            Name = "\0",
            CornerRadius = UDimNew(0, 5)
        })

        Instances:Create("UIStroke", {
            Parent = TooltipFrame.Instance,
            Name = "\0",
            Color = FromRGB(40, 38, 46),
            Thickness = 1
        })

        Instances:Create("UIPadding", {
            Parent = TooltipFrame.Instance,
            Name = "\0",
            PaddingLeft = UDimNew(0, TooltipPadX),
            PaddingRight = UDimNew(0, TooltipPadX),
        })

        local TooltipLabel = Instances:Create("TextLabel", {
            Parent = TooltipFrame.Instance,
            Name = "\0",
            FontFace = Library.Fonts.Light,
            TextColor3 = FromRGB(190, 188, 210),
            TextTransparency = 1,
            Text = "",
            BackgroundTransparency = 1,
            Size = UDim2New(0, 0, 1, 0),
            AutomaticSize = Enum.AutomaticSize.X,
            AnchorPoint = Vector2New(0, 0.5),
            Position = UDim2New(0, 0, 0.5, 0),
            TextSize = 13,
            ZIndex = 10000
        })

        Library:Connect(RunService.RenderStepped, function()
            if not TooltipVisible then return end
            local mx, my
            if touchPosition then
                mx, my = touchPosition.X, touchPosition.Y
            else
                local pos = UserInputService:GetMouseLocation()
                mx, my = pos.X, pos.Y
            end
            local ScreenSize = TooltipGui.Instance.AbsoluteSize
            local TFSize = TooltipFrame.Instance.AbsoluteSize
            local X = mx + 14
            local Y = my + 20
            if ScreenSize.X > 100 and X + TFSize.X > ScreenSize.X - 4 then
                X = mx - TFSize.X - 6
            end
            if ScreenSize.Y > 100 and Y + TFSize.Y > ScreenSize.Y - 4 then
                Y = my - TFSize.Y - 6
            end
            TooltipFrame.Instance.Position = UDim2FromOffset(
                MathClamp(X, 4, math.max(4, ScreenSize.X - TFSize.X - 4)),
                MathClamp(Y, 4, math.max(4, ScreenSize.Y - TFSize.Y - 4))
            )
        end)

        Library.ShowTooltip = function(self, Text, position)
            touchPosition = position
            local frame, label = TooltipFrame.Instance, TooltipLabel.Instance
            frame.AutomaticSize = position and Enum.AutomaticSize.Y or Enum.AutomaticSize.X
            frame.Size = position and UDim2FromOffset(math.min(286, math.max(100, TooltipGui.Instance.AbsoluteSize.X - 24)), 14)
                or UDim2FromOffset(0, 26)
            label.Position = position and UDim2FromOffset(0, 7) or UDim2New(0, 0, 0.5, 0)
            label.AnchorPoint = position and Vector2New(0, 0) or Vector2New(0, 0.5)
            label.Size = position and UDim2New(1, 0, 0, 0) or UDim2New(0, 0, 1, 0)
            label.AutomaticSize = position and Enum.AutomaticSize.Y or Enum.AutomaticSize.X
            label.TextWrapped = position ~= nil
            TooltipLabel.Instance.Text = Text
            TooltipFrame.Instance.Visible = true
            TooltipVisible = true
            Tween:Create(TooltipFrame, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {BackgroundTransparency = 0.08})
            Tween:Create(TooltipLabel, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {TextTransparency = 0})
        end

        Library.HideTooltip = function(self)
            TooltipVisible = false
            touchPosition = nil
            Tween:Create(TooltipFrame, TweenInfo.new(0.1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {BackgroundTransparency = 1})
            Tween:Create(TooltipLabel, TweenInfo.new(0.1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {TextTransparency = 1})
            task.delay(0.12, function()
                if not TooltipVisible then
                    TooltipFrame.Instance.Visible = false
                end
            end)
        end

        Library.AttachTooltip = function(self, GuiObj, Text)
            if not Text or Text == "" then return end
            local inst = (type(GuiObj) == "table" and GuiObj.Instance) or GuiObj
            if not inst then return end
            if IsMobile then
                Library:Connect(inst.InputBegan, function(input)
                    if input.UserInputType ~= Enum.UserInputType.Touch or touchTip then return end
                    local scroll = inst:FindFirstAncestorWhichIsA("ScrollingFrame")
                    local gesture = { input = input, start = input.Position, canvas = scroll and scroll.CanvasPosition }
                    touchTip = gesture
                    task.delay(0.53, function()
                        if gesture ~= touchTip or not inst.Parent or not inst.Visible
                            or (scroll and gesture.canvas ~= scroll.CanvasPosition) then return end
                        Library._tooltipHoldInput = input
                        Library:ShowTooltip(Text, input.Position)
                    end)
                end)
            end
            pcall(function()
                Library:Connect(inst.MouseEnter, function()
                    if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then return end
                    Library:ShowTooltip(Text)
                end)
                Library:Connect(inst.MouseLeave, function()
                    if not touchPosition then Library:HideTooltip() end
                end)
            end)
        end
        if IsMobile then
            Library:Connect(UserInputService.WindowFocusReleased, function()
                touchTip, Library._tooltipHoldInput = nil, nil
                if touchPosition then Library:HideTooltip() end
            end)
            Library:Connect(UserInputService.InputChanged, function(input)
                if touchTip and input == touchTip.input and (input.Position - touchTip.start).Magnitude > 7 then
                    touchTip = nil
                    if touchPosition then Library:HideTooltip() end
                end
            end)
            Library:Connect(UserInputService.InputEnded, function(input)
                if touchTip and input == touchTip.input then touchTip = nil end
                if Library._tooltipHoldInput ~= input then return end
                task.delay(0.1, function()
                    if Library._tooltipHoldInput == input then Library._tooltipHoldInput = nil end
                end)
                local shownAt = touchPosition
                task.delay(1.5, function()
                    if shownAt and touchPosition == shownAt then Library:HideTooltip() end
                end)
            end)
        end
    end

    Library.Lerp = function(self, Start, Finish, Time)
        return Start + (Finish - Start) * Time
    end

    Library.CompareVectors = function(self, PointA, PointB)
        return (PointA.X < PointB.X) or (PointA.Y < PointB.Y)
    end

    Library.IsClipped = function(self, Object, Column)
        local Parent = Column
        
        local BoundryTop = Parent.AbsolutePosition
        local BoundryBottom = BoundryTop + Parent.AbsoluteSize

        local Top = Object.AbsolutePosition
        local Bottom = Top + Object.AbsoluteSize 

        return Library:CompareVectors(Top, BoundryTop) or Library:CompareVectors(BoundryBottom, Bottom)
    end

    Library.GetCalculatedRayPosition = function(self, Position, Normal, Origin, Direction)
        local N = Normal
        local D = Direction
        local V = Origin - Position

        local Number = (N.x * V.x) + (N.y * V.y) + (N.z * V.z)
        local Den = (N.x * D.x) + (N.y * D.y) + (N.z * D.z)
        local A = -Number / Den

        return Origin + (A * Direction)
    end

    Library.UpdateText = function(self)
        for Index, Value in self.UnusedHolder.Instance:GetDescendants() do 
            if Value:IsA("TextLabel") or Value:IsA("TextButton") or Value:IsA("TextBox") then
                Value.FontFace = Library.Font
            end
        end

        for Index, Value in self.Holder.Instance:GetDescendants() do 
            if Value:IsA("TextLabel") or Value:IsA("TextButton") or Value:IsA("TextBox") then
                Value.FontFace = Library.Font
            end
        end
    end

    Library.MakeBlurred = function(self, Item, Window)
        Item = Item.Instance
        local BlurItem = Item

        local Part = Instances:Create("Part", {
            Material = Enum.Material.Glass,
            Transparency = 1,
            Reflectance = 1,
            CastShadow = false,
            Anchored = true,
            CanCollide = false,
            CanQuery = false,
            CollisionGroup = " ",
            Size = Vector3New(1, 1, 1) * 0.01,
            Color = FromRGB(0,0,0),
            Parent = Camera
        })
            
        local BlockMesh = Instances:Create("BlockMesh", {Parent = Part.Instance})

        local DepthOfField = Instances:Create("DepthOfFieldEffect", {
            Parent = Lighting,
            Enabled = true,
            FarIntensity = 0,
            FocusDistance = 0,
            InFocusRadius = 1000,
            NearIntensity = 1,
            Name = ""
        })

        Library:Connect(RunService.RenderStepped, function()
            if Window.IsOpen then
                if Item.Visible then
                    DepthOfField:Tween(nil, {NearIntensity = 1})

                    Part:Tween(nil, {Transparency = 0.97})
                    Part:Tween(nil, {Size = Vector3New(1, 1, 1) * 0.01})

                    local Corner0 = BlurItem.AbsolutePosition;
                    local Corner1 = Corner0 + BlurItem.AbsoluteSize;
                        
                    local Ray0 = Camera.ScreenPointToRay(Camera, Corner0.X, Corner0.Y, 1);
                    local Ray1 = Camera.ScreenPointToRay(Camera, Corner1.X, Corner1.Y, 1);

                    local Origin = Camera.CFrame.Position + Camera.CFrame.LookVector * (0.05 - Camera.NearPlaneZ);

                    local Normal = Camera.CFrame.LookVector;

                    local Position0 = Library:GetCalculatedRayPosition(Origin, Normal, Ray0.Origin, Ray0.Direction)
                    local Position1 = Library:GetCalculatedRayPosition(Origin, Normal, Ray1.Origin, Ray1.Direction)

                    Position0 = Camera.CFrame:PointToObjectSpace(Position0)
                    Position1 = Camera.CFrame:PointToObjectSpace(Position1)

                    local Size = Position1 - Position0
                    local Center = (Position0 + Position1) / 2

                    BlockMesh.Instance.Offset = Center
                    BlockMesh.Instance.Scale  = Size / 0.0101

                    Part.Instance.CFrame = Camera.CFrame
                else
                    DepthOfField:Tween(nil, {NearIntensity = 0})

                    --Part:Tween(nil, {Transparency = 1})
                    BlockMesh.Instance.Offset = Vector3New(0, 0, 0)
                    BlockMesh.Instance.Scale  = Vector3New(0, 0, 0)
                end
            else
                DepthOfField:Tween(nil, {NearIntensity = 0})

                --Part:Tween(nil, {Transparency = 1})
                BlockMesh.Instance.Offset = Vector3New(0, 0, 0)
                BlockMesh.Instance.Scale  = Vector3New(0, 0, 0)
            end
        end)

        TableInsert(Library.BlurInstances, Part.Instance)
        TableInsert(Library.BlurInstances, DepthOfField.Instance)
    end

    Library.EscapePattern = function(self, String)
        local ShouldEscape = false 

        if string.match(String, "[%(%)%.%%%+%-%*%?%[%]%^%$]") then
            ShouldEscape = true
        end

        if ShouldEscape then
            return StringGSub(String, "[%(%)%.%%%+%-%*%?%[%]%^%$]", "%%%1")
        end

        return String
    end

    do 
        Library.CreateColorpicker = function(self, Data)
            local Colorpicker = {
                Flag = Data.Flag,
                Window = Data.Section and Data.Section.Window,

                Hue = 0,
                Saturation = 0,
                Value = 0,

                Alpha = 0,

                Color = FromRGB(0, 0, 0),
                HexValue = "#000000",

                SavedColors = { },

                IsOpen = false 
            }

            local Items = { } do
                Items["ColorpickerButton"] = Instances:Create("TextButton", {
                    Parent = Data.Parent.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(0, 0.5),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(0, 100, 0, 20),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                if not Data.Parent2.Instance:FindFirstChild("nig") then
                    Items["PaletteIcon"] = Instances:Create("ImageLabel", {
                        Parent = Data.Parent2.Instance,
                        ImageColor3 = FromRGB(141, 141, 150),
                        BorderColor3 = FromRGB(0, 0, 0),
                        Size = UDim2New(0, 16, 0, 16),
                        AnchorPoint = Vector2New(0.5, 1),
                        Image = "rbxassetid://92464809279921",
                        Name = "nig",
                        BackgroundTransparency = 1,
                        Position = UDim2New(1, -16, 1, -6),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })                

                    Items["PaletteIcon"]:OnHover(function()
                        Items["PaletteIcon"]:Tween(nil, {ImageColor3 = Library.Theme.Accent})
                    end)
                    
                    Items["PaletteIcon"]:OnHoverLeave(function()
                        Items["PaletteIcon"]:Tween(nil, {ImageColor3 = FromRGB(141, 141, 150)})
                    end)
                end
                
                Items["Color"] = Instances:Create("Frame", {
                    Parent = Items["ColorpickerButton"].Instance,
                    Name = "\0",
                    Size = UDim2New(0, 15, 0, 15),
                    Position = UDim2New(0, 0, 0, 2),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(124, 163, 255)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Color"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["ColorpickerButton"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "#7842ff",
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 25, 0, 2),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Items["ColorpickerWindow"] = Instances:Create("TextButton", {
                    Parent = Library.UnusedHolder.Instance,
                    AutoButtonColor = false,
                    Text = "",
                    Name = "\0",
                    Visible = false,
                    Position = UDim2New(0.01075268816202879, 0, 0.0336427167057991, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 235, 0, 270),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 25)
                })  Items["ColorpickerWindow"]:AddToTheme({BackgroundColor3 = "Background"})
                
                Instances:Create("UICorner", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 6)
                })
                
                Items["Palette"] = Instances:Create("TextButton", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Position = UDim2New(0, 15, 0, 10),
                    Size = UDim2New(1, -31, 1, -159),
                    BorderSizePixel = 0,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(124, 163, 255)
                })
                
                Items["Saturation"] = Instances:Create("Frame", {
                    Parent = Items["Palette"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 1, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UIGradient", {
                    Parent = Items["Saturation"].Instance,
                    Name = "\0",
                    Transparency = NumSequence{NumSequenceKeypoint(0, 1), NumSequenceKeypoint(1, 0)}
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Saturation"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })
                
                Items["Value"] = Instances:Create("Frame", {
                    Parent = Items["Palette"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 1, 1, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(0, 0, 0)
                })
                
                Instances:Create("UIGradient", {
                    Parent = Items["Value"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Transparency = NumSequence{NumSequenceKeypoint(0, 1), NumSequenceKeypoint(1, 0)}
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Value"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Palette"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })
                
                Items["PaletteDragger"] = Instances:Create("Frame", {
                    Parent = Items["Palette"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 15, 0, 15),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 10, 0, 10),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UIStroke", {
                    Parent = Items["PaletteDragger"].Instance,
                    Name = "\0",
                    Color = FromRGB(255, 255, 255),
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["PaletteDragger"].Instance,
                    Name = "\0"
                })
                
                Items["Hue"] = Instances:Create("TextButton", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 15, 1, -131),
                    Size = UDim2New(1, -31, 0, 6),
                    BorderSizePixel = 0,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Hue"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Items["HueInline"] = Instances:Create("TextButton", {
                    Parent = Items["Hue"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2New(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["HueInline"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Instances:Create("UIGradient", {
                    Parent = Items["HueInline"].Instance,
                    Name = "\0",
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 0, 0)), RGBSequenceKeypoint(0.17, FromRGB(255, 255, 0)), RGBSequenceKeypoint(0.33, FromRGB(0, 255, 0)), RGBSequenceKeypoint(0.5, FromRGB(0, 255, 255)), RGBSequenceKeypoint(0.67, FromRGB(0, 0, 255)), RGBSequenceKeypoint(0.83, FromRGB(255, 0, 255)), RGBSequenceKeypoint(1, FromRGB(255, 0, 0))}
                })
                
                Items["HueDragger"] = Instances:Create("Frame", {
                    Parent = Items["HueInline"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 0.5),
                    Position = UDim2New(0, 15, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 12, 0, 12),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["HueDragger"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Items["Alpha"] = Instances:Create("TextButton", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 15, 1, -107),
                    Size = UDim2New(1, -31, 0, 6),
                    BorderSizePixel = 0,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(124, 163, 255)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Alpha"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Instances:Create("UIGradient", {
                    Parent = Items["Alpha"].Instance,
                    Name = "\0",
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(0, 0, 0)), RGBSequenceKeypoint(1, FromRGB(255, 255, 255))}
                })
                
                Items["AlphaDragger"] = Instances:Create("Frame", {
                    Parent = Items["Alpha"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 0.5),
                    Position = UDim2New(0, 15, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 12, 0, 12),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["AlphaDragger"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Items["SavedColors"] = Instances:Create("ScrollingFrame", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    AnchorPoint = Vector2New(0, 1),
                    BorderSizePixel = 0,
                    CanvasSize = UDim2New(0, 0, 0, 0),
                    ScrollBarImageColor3 = FromRGB(124, 163, 255),
                    MidImage = "rbxassetid://86870199131153",
                    BorderColor3 = FromRGB(0, 0, 0),
                    ScrollBarThickness = 0,
                    Size = UDim2New(1, -20, 0, 69),
                    Selectable = false,
                    TopImage = "rbxassetid://86870199131153",
                    Position = UDim2New(0, 10, 1, -30),
                    BottomImage = "rbxassetid://86870199131153",
                    BackgroundTransparency = 1,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                }) 
                
                Instances:Create("UIGridLayout", {
                    Parent = Items["SavedColors"].Instance,
                    Name = "\0",
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    CellPadding = UDim2New(0, 10, 0, 10),
                    CellSize = UDim2New(0, 25, 0, 25)
                })

                Instances:Create("UIPadding", {
                    Parent = Items["SavedColors"].Instance,
                    Name = "\0",
                    PaddingLeft = UDimNew(0, 5),
                    PaddingTop = UDimNew(0, 5),
                    PaddingRight = UDimNew(0, -125),
                    PaddingBottom = UDimNew(0, 5)
                })

                Items["HEXInput"] = Instances:Create("TextBox", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ClearTextOnFocus = false,
                    Text = "#7ca3ff",
                    AnchorPoint = Vector2New(1, 1),
                    Size = UDim2New(0, 140, 0, 20),
                    TextTransparency = 0.5,
                    PlaceholderColor3 = FromRGB(185, 185, 185),
                    Position = UDim2New(1, -8, 1, -8),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(30, 29, 31)
                })  Items["HEXInput"]:AddToTheme({BackgroundColor3 = "Outline"})

                Instances:Create("UIPadding", {
                    Parent = Items["HEXInput"].Instance,
                    Name = "\0",
                    PaddingLeft = UDimNew(0, 5),
                })
                
                Items["HexLabel"] = Instances:Create("TextLabel", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "Custom:",
                    TextTransparency = 0.5,
                    AnchorPoint = Vector2New(0, 1),
                    Size = UDim2New(0, 40, 0, 20),
                    Position = UDim2New(0, 10, 1, -8),
                    BorderSizePixel = 0,
                    TextSize = 14,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = FromRGB(30, 29, 31)
                })  Items["HexLabel"]:AddToTheme({TextColor3 = "Text"})
                
                Instances:Create("UICorner", {
                    Parent = Items["HEXInput"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })                
            end

            function Colorpicker:Get()
                return Colorpicker.Color, Colorpicker.Alpha
            end

            function Colorpicker:Update(IsFromAlpha)
                local Hue, Saturation, Value = Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value
                Colorpicker.Color = FromHSV(Hue, Saturation, Value)
                Colorpicker.HexValue = Colorpicker.Color:ToHex()

                Library.Flags[Colorpicker.Flag] = {
                    Alpha = Colorpicker.Alpha,
                    Color = Colorpicker.Color,
                    HexValue = Colorpicker.HexValue,
                    Transparency = 1 - Colorpicker.Alpha
                }

                Items["Color"]:Tween(nil, {BackgroundColor3 = Colorpicker.Color})
                Items["Palette"]:Tween(nil, {BackgroundColor3 = FromHSV(Hue, 1, 1)})
                Items["Text"].Instance.Text = ("#"..Colorpicker.HexValue):upper()
                Items["HEXInput"].Instance.Text = "#"..Colorpicker.HexValue

                if not IsFromAlpha then 
                    Items["Alpha"]:Tween(nil, {BackgroundColor3 = Colorpicker.Color})
                end

                if Data.Callback then 
                    Library:SafeCall(Data.Callback, Colorpicker.Color, Colorpicker.Alpha)
                end
            end

            function Colorpicker:SlidePalette(Input)
                local size = Items["Palette"].Instance.AbsoluteSize
                if not Input or size.X <= 0 or size.Y <= 0 then
                    return
                end

                local ValueX = MathClamp(1 - (Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) / Items["Palette"].Instance.AbsoluteSize.X, 0, 1)
                local ValueY = MathClamp(1 - (Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) / Items["Palette"].Instance.AbsoluteSize.Y, 0, 1)

                Colorpicker.Saturation = ValueX
                Colorpicker.Value = ValueY

                local SlideX = MathClamp((Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) / Items["Palette"].Instance.AbsoluteSize.X, 0, 0.955)
                local SlideY = MathClamp((Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) / Items["Palette"].Instance.AbsoluteSize.Y, 0, 0.955)

                Items["PaletteDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(SlideX, 0, SlideY, 0)})
                Colorpicker:Update()
            end
            
            function Colorpicker:SlideHue(Input)
                if not Input or Items["Hue"].Instance.AbsoluteSize.X <= 0 then
                    return
                end
                
                local ValueX = MathClamp((Input.Position.X - Items["Hue"].Instance.AbsolutePosition.X) / Items["Hue"].Instance.AbsoluteSize.X, 0, 1)

                Colorpicker.Hue = ValueX

                local SlideX = MathClamp((Input.Position.X - Items["Hue"].Instance.AbsolutePosition.X) / Items["Hue"].Instance.AbsoluteSize.X, 0, 0.955)

                Items["HueDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(SlideX, 0, 0.5, 0)})
                Colorpicker:Update()
            end

            function Colorpicker:SlideAlpha(Input)
                if not Input or Items["Alpha"].Instance.AbsoluteSize.X <= 0 then
                    return
                end

                local ValueX = MathClamp((Input.Position.X - Items["Alpha"].Instance.AbsolutePosition.X) / Items["Alpha"].Instance.AbsoluteSize.X, 0, 1)

                Colorpicker.Alpha = ValueX

                local SlideX = MathClamp((Input.Position.X - Items["Alpha"].Instance.AbsolutePosition.X) / Items["Alpha"].Instance.AbsoluteSize.X, 0, 0.955)

                Items["AlphaDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(SlideX, 0, 0.5, 0)})
                Colorpicker:Update(true)
            end

            local Debounce = false
            local RenderStepped  
            local paletteInput, updateColor

            function Colorpicker:SetOpen(Bool)
                if Debounce then 
                    return
                end

                Colorpicker.IsOpen = Bool

                Debounce = true 

                if Colorpicker.IsOpen then 
                    Items["ColorpickerWindow"].Instance.Visible = true
                    Items["ColorpickerWindow"].Instance.Parent = Library.Holder.Instance
                    
                    RenderStepped = Library:Connect(RunService.RenderStepped, function()
                        if IsMobile then
                            Library:PositionPopup(Items["ColorpickerWindow"].Instance, Items["ColorpickerButton"].Instance)
                            return
                        end
                        Items["ColorpickerWindow"].Instance.Position = UDim2New(
                            0, 
                            Items["ColorpickerButton"].Instance.AbsolutePosition.X, 
                            0, 
                            Items["ColorpickerButton"].Instance.AbsolutePosition.Y + Items["ColorpickerButton"].Instance.AbsoluteSize.Y + 5
                        )
                    end)

                    if Data.Section.IsSettings ~= true then
                        --print("sus")
                        for Index, Value in Library.OpenFrames do 
                            if Value ~= Colorpicker then
                                Value:SetOpen(false)
                            end
                        end
                    end

                    Library.OpenFrames[Colorpicker] = Colorpicker 
                else
                    paletteInput, updateColor = nil, nil
                    if not Data.Section.IsSettings then
                        --print("sus2")
                        if Library.OpenFrames[Colorpicker] then 
                            Library.OpenFrames[Colorpicker] = nil
                        end
                    end

                    if RenderStepped then 
                        Library:Disconnect(RenderStepped.Name)
                        RenderStepped = nil
                    end
                end

                local Descendants = Items["ColorpickerWindow"].Instance:GetDescendants()
                TableInsert(Descendants, Items["ColorpickerWindow"].Instance)

                local NewTween

                for Index, Value in Descendants do 
                    local TransparencyProperty = Tween:GetProperty(Value)

                    if not TransparencyProperty then
                        continue 
                    end

                    if not Value.ClassName:find("UI") then 
                        Value.ZIndex = (Colorpicker.IsOpen and Data.Section.IsSettings and 9) or (Colorpicker.IsOpen and not Data.Section.IsSettings and 3) or 1
                    end

                    if type(TransparencyProperty) == "table" then 
                        for _, Property in TransparencyProperty do 
                            NewTween = Tween:FadeItem(Value, Property, Bool, Library.FadeSpeed)
                        end
                    else
                        NewTween = Tween:FadeItem(Value, TransparencyProperty, Bool, Library.FadeSpeed)
                    end
                end
                
                NewTween.Tween.Completed:Once(function()
                    Debounce = false 
                    Items["ColorpickerWindow"].Instance.Visible = Colorpicker.IsOpen
                    task.wait(0.2)
                    Items["ColorpickerWindow"].Instance.Parent = not Colorpicker.IsOpen and Library.UnusedHolder.Instance or Library.Holder.Instance
                end)
            end

            function Colorpicker:Set(Color, Alpha)
                if type(Color) == "table" then
                    Color = FromRGB(Color[1], Color[2], Color[3])
                    Alpha = Color[4]
                elseif type(Color) == "string" then
                    Color = FromHex(Color)
                end 

                Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value = Color:ToHSV()
                Colorpicker.Alpha = Alpha or 0  

                local PaletteValueX = MathClamp(1 - Colorpicker.Saturation, 0, 0.955)
                local PaletteValueY = MathClamp(1 - Colorpicker.Value, 0, 0.955)

                local AlphaPositionX = MathClamp(Colorpicker.Alpha, 0, 0.955)
                    
                local HuePositionX = MathClamp(Colorpicker.Hue, 0, 0.955)

                Items["PaletteDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(PaletteValueX, 0, PaletteValueY, 0)})
                Items["HueDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(HuePositionX, 0, 0.5, 0)})
                Items["AlphaDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(AlphaPositionX, 0, 0.5, 0)})
                Colorpicker:Update()
            end

            Items["ColorpickerButton"]:Connect("Activated", function()
                Colorpicker:SetOpen(not Colorpicker.IsOpen)
            end)

            for name, slide in {
                Palette = Colorpicker.SlidePalette,
                HueInline = Colorpicker.SlideHue,
                Alpha = Colorpicker.SlideAlpha,
            } do
                Items[name]:Connect("InputBegan", function(input)
                    if paletteInput or (input.UserInputType ~= Enum.UserInputType.Touch
                        and input.UserInputType ~= Enum.UserInputType.MouseButton1) then return end
                    paletteInput, updateColor = input, slide
                    updateColor(Colorpicker, input)
                end)
            end
            Library:Connect(UserInputService.InputChanged, function(input)
                if paletteInput and (input == paletteInput or (paletteInput.UserInputType == Enum.UserInputType.MouseButton1
                    and input.UserInputType == Enum.UserInputType.MouseMovement)) then
                    updateColor(Colorpicker, input)
                end
            end)
            Library:Connect(UserInputService.InputEnded, function(input)
                if input == paletteInput then paletteInput, updateColor = nil, nil end
            end)
            Library:Connect(UserInputService.WindowFocusReleased, function() paletteInput, updateColor = nil, nil end)


            local function AddColor(Color)
                    local SaveIndex = #Colorpicker.SavedColors + 1

                    local SavedColor = Instances:Create("TextButton", {
                        Parent = Items["SavedColors"].Instance,
                        Name = "\0",
                        FontFace = Library.Font,
                        TextColor3 = FromRGB(0, 0, 0),
                        BorderColor3 = FromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        Size = UDim2New(0, 200, 0, 50),
                        BorderSizePixel = 0,
                        TextSize = 14,
                        BackgroundTransparency = 1,
                        ZIndex = 4,
                        BackgroundColor3 = Color
                    })
                    
                    Instances:Create("UICorner", {
                        Parent = SavedColor.Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 6),
                    })                

                    local UIStroke = Instances:Create("UIStroke", {
                        Parent = SavedColor.Instance,
                        Name = "\0",
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Color = FromRGB(255, 255, 255),
                        Thickness = 1.5,
                        Transparency = 1
                    })

                    SavedColor:OnHover(function()
                        UIStroke:Tween(nil, {Transparency = 0})
                    end)

                    SavedColor:OnHoverLeave(function()
                        UIStroke:Tween(nil, {Transparency = 1})
                    end)
    
                    Colorpicker.SavedColors[SaveIndex] = {
                        Color = Color,
                        Alpha = Colorpicker.Alpha,
                    }
    
                    SavedColor:Connect("Activated", function()
                        local NewColorData = Colorpicker.SavedColors[SaveIndex]
                        Colorpicker:Set(NewColorData.Color, NewColorData.Alpha)
                    end)

                    SavedColor:Tween(nil, {BackgroundTransparency = 0})
            end

            local Colors = {
                ["Orange"] = FromRGB(245, 114, 66),
                ["Pink"] = FromRGB(245, 66, 191),
                ["Purple"] = FromRGB(124, 54, 245),
                ["Pink 2"] = FromRGB(202, 110, 255),
                ["Pink 3"] = FromRGB(250, 142, 239),
                ["Yellow"] = FromRGB(214, 206, 92),
                ["Orange 2"] = FromRGB(255, 93, 48),
                ["Orange 3"] = FromRGB(255, 169, 56),   
                ["Green"] = FromRGB(0, 171, 0),
                ["Blue"] = FromRGB(0, 116, 224),
                ["Maroon"] = FromRGB(120, 0, 76),
                ["Whiteish Pink"] = FromRGB(255, 194, 245),         
                ["White"] = FromRGB(255, 255, 255),
                ["Red"] = FromRGB(255, 0, 0),
                ["Sky Blue"] = FromRGB(171, 209, 255),
            }

            AddColor(Colors["Orange"])
            AddColor(Colors["Pink"])
            AddColor(Colors["Purple"])
            AddColor(Colors["Pink 2"])
            AddColor(Colors["Pink 3"])
            AddColor(Colors["Yellow"])
            AddColor(Colors["Orange 2"])
            AddColor(Colors["Orange 3"])
            AddColor(Colors["Green"])
            AddColor(Colors["Blue"])
            AddColor(Colors["Maroon"])
            AddColor(Colors["Whiteish Pink"]) -- had to do it in order
            AddColor(Colors["White"])
            AddColor(Colors["Red"])
            AddColor(Colors["Sky Blue"])

            Items["HEXInput"]:Connect("FocusLost", function()
                Colorpicker:Set(tostring(Items["HEXInput"].Instance.Text), Colorpicker.Alpha)
            end)

            Library:Connect(UserInputService.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if not Colorpicker.IsOpen then
                        return
                    end

                    if Library:IsPointOverFrame(Items["ColorpickerWindow"], Input.Position)
                        or Library:IsPointOverFrame(Items["ColorpickerButton"], Input.Position) then
                        return
                    end

                    Colorpicker:SetOpen(false)
                end
            end)

            if Data.Default then
                Colorpicker:Set(Data.Default, Data.Alpha)
            end

            Library.SetFlags[Colorpicker.Flag] = function(Value, Alpha)
                Colorpicker:Set(Value, Alpha)
            end

            return Colorpicker, Items 
        end

        Library.KeybindList = function(self, Title)
            local KeybindList = { }
            Library.KeyList = KeybindList

            local Items = { } do 
                Items["KeybindsList"] = Instances:Create("Frame", {
                    Parent = Library.Holder.Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 0),
                    BackgroundTransparency = 0.30000001192092896,
                    Position = UDim2New(0, 20, 0, 72),
                    Size = UDim2New(0, 100, 0, 30),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BackgroundColor3 = FromRGB(27, 25, 29)
                })  Items["KeybindsList"]:AddToTheme({BackgroundColor3 = "Section Background"})

                Items["KeybindsList"]:MakeDraggableTween()
                
                Instances:Create("UICorner", {
                    Parent = Items["KeybindsList"].Instance,
                    Name = "\0"
                })
                
                Items["Top"] = Instances:Create("Frame", {
                    Parent = Items["KeybindsList"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 12, 0, 40),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(31, 31, 36)
                })  Items["Top"]:AddToTheme({BackgroundColor3 = "Section Background 2"})
                
                Items["Icon"] = Instances:Create("ImageLabel", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 21, 0, 20),
                    AnchorPoint = Vector2New(0, 0.5),
                    Image = "rbxassetid://81598136527047",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 15, 0.5, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UIGradient", {
                    Parent = Items["Icon"].Instance,
                    Name = "\0",
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(131, 131, 131)), RGBSequenceKeypoint(1, FromRGB(255, 255, 255))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Items["Title"] = Instances:Create("TextLabel", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(248, 248, 248),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Title,
                    AutomaticSize = Enum.AutomaticSize.X,
                    AnchorPoint = Vector2New(0, 0.5),
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 45, 0.5, -1),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 15,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Title"]:AddToTheme({TextColor3 = "Text"})

                
                Instances:Create("UICorner", {
                    Parent = Items["Top"].Instance,
                    Name = "\0"
                })
                
                Instances:Create("Frame", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 10, 0, 5),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(31, 31, 36)
                }):AddToTheme({BackgroundColor3 = "Section Background 2"})
                
                Instances:Create("Frame", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(1, 1),
                    Position = UDim2New(1, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 10, 0, 5),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(31, 31, 36)
                }):AddToTheme({BackgroundColor3 = "Section Background 2"})
                
                Items["Content"] = Instances:Create("Frame", {
                    Parent = Items["KeybindsList"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 40),
                    Size = UDim2New(1, 12, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIListLayout", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 4),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Instances:Create("UIPadding", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 8),
                    PaddingBottom = UDimNew(0, 8),
                    PaddingRight = UDimNew(0, 8),
                    PaddingLeft = UDimNew(0, 8)
                })
                
                Instances:Create("UIPadding", {
                    Parent = Items["KeybindsList"].Instance,
                    Name = "\0",
                    PaddingRight = UDimNew(0, 12)
                })                
            end

            function KeybindList:SetVisibility(Bool)
                Items["KeybindsList"].Instance.Visible = Bool
            end

            function KeybindList:Add(Name, Key)
                local NewKey = Instances:Create("TextButton", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 20),
                    BorderSizePixel = 0,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                local NewKeyAccent = Instances:Create("Frame", {
                    Parent = NewKey.Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 0.5),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0.5, 0),
                    Size = UDim2New(0, 6, 0, 6),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIGradient",{
                    Parent = NewKeyAccent.Instance,
                    Name = "\0",
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Instances:Create("UICorner", {
                    Parent = NewKeyAccent.Instance,
                    Name = "\0"
                })
                
                local NewKeyText = Instances:Create("TextLabel", {
                    Parent = NewKey.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    TextTransparency = 0.30000001192092896,
                    Text = Name .. " ["..Key.."]",
                    Size = UDim2New(0, 0, 0, 15),
                    AnchorPoint = Vector2New(0, 0.5),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  NewKeyText:AddToTheme({TextColor3 = "Text"})

                function NewKey:Set(Name, Key)
                    NewKeyText.Instance.Text = Name .. " ["..Key.."]"
                end

                function NewKey:SetStatus(Bool)
                    if Bool then 
                        NewKeyText:Tween(nil, {Position = UDim2New(0, 15, 0.5, 0), TextTransparency = 0})
                        NewKeyAccent:Tween(nil, {BackgroundTransparency = 0})
                    else
                        NewKeyText:Tween(nil, {Position = UDim2New(0, 0, 0.5, 0), TextTransparency = 0.3})
                        NewKeyAccent:Tween(nil, {BackgroundTransparency = 1})
                    end
                end

                return NewKey
            end

            return KeybindList
        end

        Library.Notification = function(self, Data)
            local Items = { } do 
                Items["Notification"] = Instances:Create("Frame", {
                    Parent = Library.NotifHolder.Instance,
                    Name = "\0",
                    BackgroundTransparency = 0.3499999940395355,
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2New(0, 280, 0, 0),
                    BackgroundColor3 = FromRGB(27, 25, 29)
                })

                Instances:Create("UICorner", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Instances:Create("UIPadding", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 10),
                    PaddingBottom = UDimNew(0, 10),
                    PaddingRight = UDimNew(0, 10),
                    PaddingLeft = UDimNew(0, 10)
                })

                Instances:Create("UIListLayout", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = UDimNew(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Top
                })

                Items["HeaderRow"] = Instances:Create("Frame", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 18),
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Title"] = Instances:Create("TextLabel", {
                    Parent = Items["HeaderRow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Data.Title,
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, -22, 0, 15),
                    BorderSizePixel = 0,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Title"]:AddToTheme({TextColor3 = "Text"})

                local iconId = Data.Icon or "97594400820219"
                Items["Icon"] = Instances:Create("ImageLabel", {
                    Parent = Items["HeaderRow"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    Position = UDim2New(1, 0, 0, 0),
                    Image = "rbxassetid://"..tostring(iconId),
                    BackgroundTransparency = 1,
                    Size = UDim2New(0, 16, 0, 16),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                if not Data.IconColor then
                    Instances:Create("UIGradient", {
                        Parent = Items["Icon"].Instance,
                        Name = "\0",
                        Rotation = -115,
                        Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                    }):AddToTheme({Color = function()
                        return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                    end})
                else
                    Instances:Create("UIGradient", {
                        Parent = Items["Icon"].Instance,
                        Name = "\0",
                        Rotation = -115,
                        Color = RGBSequence{RGBSequenceKeypoint(0, Data.IconColor.Start), RGBSequenceKeypoint(1, Data.IconColor.End)}
                    })
                end

                Items["Description"] = Instances:Create("TextLabel", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    TextTransparency = 0.30000001192092896,
                    Text = Data.Description,
                    Size = UDim2New(1, 0, 0, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    TextWrapped = true,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    LayoutOrder = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Description"]:AddToTheme({TextColor3 = "Text"})

                Items["AccentHolder"] = Instances:Create("Frame", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 4),
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                    LayoutOrder = 3,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Accent"] = Instances:Create("Frame", {
                    Parent = Items["AccentHolder"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(1, 0.5),
                    Position = UDim2New(1, 0, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UICorner", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
            end

            local fadeInfo = TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

            Items["Title"].Instance.TextTransparency = 1
            Items["Description"].Instance.TextTransparency = 1
            Items["Icon"].Instance.ImageTransparency = 1
            Items["Notification"].Instance.BackgroundTransparency = 1
            Items["Accent"].Instance.BackgroundTransparency = 1
            Items["Accent"].Instance.Size = UDim2New(0, 0, 1, 0)

            Library:Thread(function()
                task.wait(0.05)
                Items["Title"]:Tween(fadeInfo, {TextTransparency = 0})
                Items["Description"]:Tween(fadeInfo, {TextTransparency = 0.3})
                Items["Icon"]:Tween(fadeInfo, {ImageTransparency = 0})
                Items["Notification"]:Tween(fadeInfo, {BackgroundTransparency = 0.35})
                Items["Accent"]:Tween(fadeInfo, {BackgroundTransparency = 0})

                local hold = math.clamp(tonumber(Data.Duration) or tonumber(Data.Time) or 3, 0.5, 120)
                task.wait(0.14)
                Items["Accent"].Instance.Size = UDim2New(1, 0, 1, 0)
                Items["Accent"]:Tween(TweenInfo.new(hold, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {Size = UDim2New(0, 0, 1, 0)})

                task.wait(hold + 0.05)

                Items["Title"]:Tween(fadeInfo, {TextTransparency = 1})
                Items["Description"]:Tween(fadeInfo, {TextTransparency = 1})
                Items["Icon"]:Tween(fadeInfo, {ImageTransparency = 1})
                Items["Notification"]:Tween(fadeInfo, {BackgroundTransparency = 1})
                Items["Accent"]:Tween(fadeInfo, {BackgroundTransparency = 1})

                task.wait(0.5)
                if Items["Notification"] and Items["Notification"].Instance then
                    Items["Notification"]:Clean()
                end
            end)
        end

        -- In-UI changelog sheet, centered on the Mentality window.
        -- Same text is saved in Samuraa1Hub/Changelogs and skipped next time.
        -- Force = true (or Always) opens again. Remember = false never saves.
        -- Library:Changelog({ Title = "...", Text = "...", Buttons = { { Name = "Discord", Clipboard = "https://discord.gg/..." } } })
        Library.Changelog = function(self, Data)
            if self ~= Library then
                Data = self
            end
            if type(Data) == "string" then
                Data = { Text = Data }
            end
            Data = Data or {}

            if not Library.Holder or not Library.Holder.Instance then
                return nil
            end

            local api = {}
            local cleaned = false
            local closing = false
            local conns = {}
            local shellThemed = {}
            local rowThemed = {}
            local rowRefs = {}

            local Z_BACK = 100300
            local Z_MODAL = 100310
            local Z_UI = 100330
            local Z_BTN = 100360

            local touchUi = IsMobile == true
            local showSearch = Data.Search ~= false
            local PAD = 16
            local closeSize = touchUi and 42 or 36
            local headerH = touchUi and 68 or 62
            local searchH = showSearch and (touchUi and 46 or 40) or 0
            local footerH = touchUi and 48 or 42
            local gapAfterHeader = 10
            local gapAfterSearch = showSearch and 10 or 0
            local gapAboveFooter = 14
            local bottomPad = PAD + (touchUi and 6 or 0)

            local function trim(value)
                return (tostring(value or ""):match("^%s*(.-)%s*$")) or ""
            end

            local function listen(signal, fn)
                if not signal or type(fn) ~= "function" then
                    return nil
                end
                local ok, conn = pcall(function()
                    return signal:Connect(fn)
                end)
                if ok and conn then
                    TableInsert(conns, conn)
                    return conn
                end
                return nil
            end

            local function detachList(list)
                if not list or not Library then
                    return
                end
                local drop = {}
                for _, inst in list do
                    drop[inst] = true
                    if Library.ThemeMap then
                        Library.ThemeMap[inst] = nil
                    end
                end
                if Library.ThemeItems then
                    local kept = {}
                    for _, item in Library.ThemeItems do
                        if not drop[item.Item] then
                            TableInsert(kept, item)
                        end
                    end
                    Library.ThemeItems = kept
                end
                table.clear(list)
            end

            local function bindTheme(wrapper, props, bucket)
                wrapper:AddToTheme(props)
                TableInsert(bucket, wrapper.Instance)
                return wrapper
            end

            local function accentFill(parent, bucket, rotation)
                local grad = Instances:Create("UIGradient", {
                    Parent = parent,
                    Rotation = rotation or -115,
                })
                return bindTheme(grad, { Color = function()
                    return RGBSequence{
                        RGBSequenceKeypoint(0, Library.Theme.Accent),
                        RGBSequenceKeypoint(1, Library.Theme.AccentGradient),
                    }
                end }, bucket)
            end

            local function lift(inst, minZ)
                if not inst then
                    return
                end
                if inst:IsA("GuiObject") and inst.ZIndex < minZ then
                    inst.ZIndex = minZ
                end
                for _, desc in inst:GetDescendants() do
                    if desc:IsA("GuiObject") and desc.ZIndex < minZ then
                        desc.ZIndex = minZ
                    end
                end
            end

            local function bindPress(button, fn)
                local last = 0
                local function fire()
                    local now = os.clock()
                    if now - last < 0.22 then
                        return
                    end
                    last = now
                    fn()
                end
                listen(button.Instance.Activated, fire)
                listen(button.Instance.MouseButton1Down, fire)
                listen(button.Instance.MouseButton1Click, fire)
            end

            local function tactile(button)
                local sc = Instance.new("UIScale")
                sc.Name = "\0"
                sc.Parent = button.Instance
                local function down(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        TweenService:Create(sc, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.96 }):Play()
                    end
                end
                local function up(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        TweenService:Create(sc, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 }):Play()
                    end
                end
                listen(button.Instance.InputBegan, down)
                listen(button.Instance.InputEnded, up)
            end

            local function readableOnAccent()
                local color = Library.Theme.Accent
                local luminance = (color.R * 0.2126) + (color.G * 0.7152) + (color.B * 0.0722)
                if luminance > 0.64 then
                    return FromRGB(18, 18, 22)
                end
                return FromRGB(255, 255, 255)
            end

            local function pushNotice(title, body, duration)
                if Data.Notifications == false or not Library or not Library.Notification then
                    return
                end
                Library:Notification({
                    Title = title or "Changelog",
                    Description = body or "",
                    Duration = duration or 3,
                })
                pcall(function()
                    local holder = Library.NotifHolder and Library.NotifHolder.Instance
                    if not holder then
                        return
                    end
                    local kids = holder:GetChildren()
                    for index = #kids, 1, -1 do
                        local child = kids[index]
                        if child:IsA("Frame") then
                            child.ZIndex = 100520
                            for _, desc in child:GetDescendants() do
                                if desc:IsA("GuiObject") then
                                    desc.ZIndex = 100521
                                end
                            end
                            break
                        end
                    end
                end)
            end

            local TAG_KIND = {
                ["+"] = "add",
                ["-"] = "remove",
                ["*"] = "update",
                ["!"] = "fix",
                ["?"] = "note",
            }
            local KIND_ALIAS = {
                ["+"] = "add", add = "add", added = "add",
                ["-"] = "remove", remove = "remove", del = "remove", removed = "remove", delete = "remove",
                ["*"] = "update", update = "update", change = "update", changed = "update",
                ["!"] = "fix", fix = "fix", fixed = "fix",
                ["?"] = "note", note = "note",
                version = "version", section = "section", header = "section",
                bullet = "bullet", text = "text",
            }
            local SEARCH_HINT = {
                add = "add added",
                remove = "remove removed delete",
                update = "update changed",
                fix = "fix fixed",
                note = "note",
                version = "version",
                section = "section",
            }
            local SECTION_NAMES = {
                ["what's new"] = true,
                ["improvements"] = true,
                ["bug fixes"] = true,
                ["known issues"] = true,
                ["notes"] = true,
            }

            local function kindOf(value)
                if type(value) ~= "string" then
                    return "text"
                end
                return KIND_ALIAS[value] or KIND_ALIAS[StringLower(value)] or "text"
            end

            local function stamp(entry)
                entry.search = StringLower((entry.text or "") .. " " .. (SEARCH_HINT[entry.kind] or ""))
                return entry
            end

            local function parseChangelog(raw)
                local out = {}
                raw = tostring(raw or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
                for line in (raw .. "\n"):gmatch("(.-)\n") do
                    local text = trim(line)
                    if text == "" or text:find("^```") or text:match("^%-%-%-+$") or text:sub(1, 2) == "||" then
                        continue
                    end
                    text = trim(text:gsub("%*%*(.-)%*%*", "%1"):gsub("`", ""):gsub("^#+%s*", ""))
                    if text == "" then
                        continue
                    end

                    local tag, rest = text:match("^%[([+%-%*!%?])%]%s*(.*)$")
                    if tag and TAG_KIND[tag] then
                        local kind = TAG_KIND[tag]
                        local body = trim(rest)
                        if body == "" then
                            body = text
                        end
                        TableInsert(out, stamp({ kind = kind, text = body }))
                        continue
                    end

                    local sym, symBody = text:match("^([+%*])%s+(.+)$")
                    if sym and symBody then
                        TableInsert(out, stamp({ kind = sym == "+" and "add" or "update", text = trim(symBody) }))
                        continue
                    end

                    local mark, markBody = text:match("^([!%?])%s+(.+)$")
                    if mark and markBody then
                        TableInsert(out, stamp({ kind = mark == "!" and "fix" or "note", text = trim(markBody) }))
                        continue
                    end

                    if text:match("^[Vv]ersion%s*:") or text:match("^[Rr]elease%s+[Dd]ate%s*:") or text:match("^v%d+[%d%.]*") then
                        TableInsert(out, stamp({ kind = "version", text = text }))
                        continue
                    end

                    local bracket = text:match("^%[(.+)%]$")
                    if bracket then
                        TableInsert(out, stamp({ kind = "section", text = trim(bracket) }))
                        continue
                    end

                    local lower = StringLower(text)
                    if SECTION_NAMES[lower] or (text:sub(-1) == ":" and #text <= 48 and not text:find("://", 1, true)) then
                        TableInsert(out, stamp({ kind = "section", text = text:gsub(":$", "") }))
                        continue
                    end

                    local bullet = text:match("^[•·]%s*(.+)$") or text:match("^%-%s+(.+)$")
                    if bullet then
                        TableInsert(out, stamp({ kind = "bullet", text = trim(bullet) }))
                        continue
                    end

                    TableInsert(out, stamp({ kind = "text", text = text }))
                end
                return out
            end

            local function normalizeEntries(list)
                local out = {}
                for _, item in list do
                    if type(item) == "string" then
                        local parsed = parseChangelog(item)
                        for _, entry in parsed do
                            TableInsert(out, entry)
                        end
                    elseif type(item) == "table" then
                        local text = trim(item.Text or item.Line or item.Name or "")
                        if text ~= "" then
                            TableInsert(out, stamp({
                                kind = kindOf(item.Kind or item.Tag or item.Type or "text"),
                                text = text,
                            }))
                        end
                    end
                end
                return out
            end

            local entries
            if type(Data.Entries) == "table" and #Data.Entries > 0 then
                entries = normalizeEntries(Data.Entries)
            else
                entries = parseChangelog(Data.Text or Data.ChangelogText or Data.Body or Data.Content or "")
            end

            local baseSubtitle = ""
            if Data.Subtitle ~= nil then
                baseSubtitle = tostring(Data.Subtitle)
            elseif Data.Game ~= nil then
                baseSubtitle = tostring(Data.Game)
            else
                for _, entry in entries do
                    if entry.kind == "version" then
                        baseSubtitle = entry.text
                        break
                    end
                end
            end

            local titleText = tostring(Data.Title or Data.Name or "Changelogs")
            local iconName = Data.Icon or "file-text"

            local function changelogBody()
                if type(Data.Entries) == "table" and #Data.Entries > 0 then
                    local lines = {}
                    for _, entry in entries do
                        TableInsert(lines, tostring(entry.kind) .. "\t" .. tostring(entry.text))
                    end
                    return TableConcat(lines, "\n")
                end
                return trim(tostring(Data.Text or Data.ChangelogText or Data.Body or Data.Content or ""))
            end

            local function filePart(value)
                return value:gsub("[^%w%._%-]+", "_"):gsub("^_+", ""):gsub("_+$", ""):sub(1, 64)
            end

            local version = Data.Version ~= nil and tostring(Data.Version) or nil
            local function seenFile()
                local folder = Library.Folders.Directory .. "/Changelogs"
                local safe = filePart(titleText)
                if safe == "" then
                    safe = "Changelog"
                end
                if version then safe = safe .. "--" .. filePart(version) end
                return folder, folder .. "/" .. safe .. ".txt"
            end

            local body = changelogBody()
            local seenValue = version or body
            local _, seenPath = seenFile()
            local env = getgenv()
            if type(env.MentalityUISeenChangelogs) ~= "table" then env.MentalityUISeenChangelogs = {} end
            local seen = env.MentalityUISeenChangelogs
            local remember = Data.Force ~= true and Data.Always ~= true and Data.Remember ~= false
            if remember then
                if seen[seenPath] == seenValue then return nil end
                local alreadySeen
                pcall(function()
                    alreadySeen = isfile(seenPath) and readfile(seenPath) == seenValue
                end)
                if alreadySeen then
                    seen[seenPath] = seenValue
                    return nil
                end
            end

            local previous = Library._changelog
            if previous and type(previous.Destroy) == "function" then
                previous._silent = true
                Library._changelog = nil
                pcall(previous.Destroy)
            end

            local function collectButtons(source)
                local list = {}
                local function push(entry)
                    if type(entry) ~= "table" then
                        return
                    end
                    local name = entry.Name or entry.Text or entry.Label
                    if name == nil or tostring(name) == "" then
                        return
                    end
                    local close = entry.Close == true or StringLower(tostring(name)) == "close"
                    TableInsert(list, {
                        Name = tostring(name),
                        Icon = entry.Icon,
                        Clipboard = entry.Clipboard or entry.Copy,
                        Callback = entry.Callback,
                        Primary = entry.Primary == true or close,
                        Close = close,
                    })
                end
                if type(source.Buttons) == "table" then
                    for _, entry in source.Buttons do
                        push(entry)
                    end
                end
                local alt = source.Altbutton or source.AltButton
                if type(alt) == "table" then
                    push({
                        Name = alt.Name,
                        Icon = alt.Icon or (alt.Clipboard and "copy" or nil),
                        Clipboard = alt.Clipboard,
                        Callback = alt.Callback,
                    })
                end
                local hasClose = false
                for _, entry in list do
                    if entry.Close then
                        hasClose = true
                        entry.Primary = true
                    end
                end
                if not hasClose then
                    push({
                        Name = source.CloseText or "Close",
                        Close = true,
                        Primary = true,
                    })
                end
                return list
            end

            local buttons = collectButtons(Data)

            local hostInst = Library.Holder.Instance
            if Library.MainFrame and Library.MainFrame.Instance and Library.MainFrame.Instance.Parent then
                hostInst = Library.MainFrame.Instance
            end

            local layer = Instances:Create("Frame", {
                Parent = hostInst,
                Name = "\0",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2New(1, 0, 1, 0),
                ZIndex = Z_BACK,
                Active = true,
            })

            local backdrop = Instances:Create("TextButton", {
                Parent = layer.Instance,
                Name = "\0",
                AutoButtonColor = false,
                Text = "",
                BorderSizePixel = 0,
                Size = UDim2New(1, 0, 1, 0),
                BackgroundColor3 = FromRGB(5, 5, 8),
                BackgroundTransparency = 1,
                ZIndex = Z_BACK,
                Active = true,
            })

            local modal = Instances:Create("Frame", {
                Parent = layer.Instance,
                Name = "\0",
                AnchorPoint = Vector2New(0.5, 0.5),
                Position = UDim2New(0.5, 0, 0.5, 0),
                Size = UDim2New(0.9, 0, 0.88, 0),
                BackgroundColor3 = Library.Theme.Background,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                Active = true,
                ZIndex = Z_MODAL,
            })
            bindTheme(modal, { BackgroundColor3 = "Background" }, shellThemed)
            Instances:Create("UICorner", {
                Parent = modal.Instance,
                CornerRadius = UDimNew(0, 16),
            })
            Instances:Create("UIGradient", {
                Parent = modal.Instance,
                Rotation = 90,
                Color = RGBSequence{
                    RGBSequenceKeypoint(0, Color3.new(1, 1, 1)),
                    RGBSequenceKeypoint(1, Color3.new(1, 1, 1)),
                },
                Transparency = NumSequence{
                    NumSequenceKeypoint(0, 0.88),
                    NumSequenceKeypoint(0.3, 0.96),
                    NumSequenceKeypoint(1, 1),
                },
            })
            local modalStroke = Instances:Create("UIStroke", {
                Parent = modal.Instance,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Thickness = 1.25,
                Transparency = 0.28,
                Color = Library.Theme.Accent,
            })
            bindTheme(modalStroke, { Color = function()
                return Library.Theme.Accent:Lerp(Library.Theme.Outline, 0.42)
            end }, shellThemed)

            local scale = Instance.new("UIScale")
            scale.Name = "\0"
            scale.Scale = 0.94
            scale.Parent = modal.Instance

            local scrollTop = PAD + headerH + gapAfterHeader + searchH + gapAfterSearch
            local scrollBottom = bottomPad + footerH + gapAboveFooter

            local header = Instances:Create("Frame", {
                Parent = modal.Instance,
                Name = "\0",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2New(0, PAD, 0, PAD - 2),
                Size = UDim2New(1, -PAD * 2, 0, headerH),
                ZIndex = Z_UI,
                Active = false,
            })

            local dragBtn = Instances:Create("Frame", {
                Parent = header.Instance,
                Name = "\0",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2New(1, -(closeSize + 8), 1, 0),
                ZIndex = Z_UI,
                Active = false,
            })

            local badge = Instances:Create("Frame", {
                Parent = dragBtn.Instance,
                Name = "\0",
                AnchorPoint = Vector2New(0, 0.5),
                Position = UDim2New(0, 0, 0.5, 0),
                Size = UDim2FromOffset(40, 40),
                BackgroundColor3 = Library.Theme.Accent,
                BackgroundTransparency = 0.84,
                BorderSizePixel = 0,
                ZIndex = Z_UI + 1,
                Active = false,
            })
            bindTheme(badge, { BackgroundColor3 = "Accent" }, shellThemed)
            Instances:Create("UICorner", {
                Parent = badge.Instance,
                CornerRadius = UDimNew(0, 12),
            })
            local badgeStroke = Instances:Create("UIStroke", {
                Parent = badge.Instance,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Thickness = 1,
                Transparency = 0.45,
                Color = Library.Theme.Accent,
            })
            bindTheme(badgeStroke, { Color = "Accent" }, shellThemed)

            local badgeIcon = Instances:Create("ImageLabel", {
                Parent = badge.Instance,
                Name = "\0",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2New(0.5, 0.5),
                Position = UDim2New(0.5, 0, 0.5, 0),
                Size = UDim2FromOffset(18, 18),
                ZIndex = Z_UI + 2,
                Active = false,
            })
            Library:SetIcon(badgeIcon.Instance, iconName)
            accentFill(badgeIcon.Instance, shellThemed, -115)

            local title = Instances:Create("TextLabel", {
                Parent = dragBtn.Instance,
                Name = "\0",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2New(0, 52, 0, touchUi and 8 or 6),
                Size = UDim2New(1, -60, 0, 24),
                FontFace = Library.Fonts.ExtraBold,
                Text = titleText,
                TextSize = touchUi and 18 or 20,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextColor3 = FromRGB(255, 255, 255),
                ZIndex = Z_UI + 2,
                Active = false,
            })
            pcall(function()
                title.Instance.TextTruncate = Enum.TextTruncate.AtEnd
            end)
            accentFill(title.Instance, shellThemed, -90)

            local metaLabel = Instances:Create("TextLabel", {
                Parent = dragBtn.Instance,
                Name = "\0",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2New(0, 52, 0, touchUi and 34 or 32),
                Size = UDim2New(1, -60, 0, 16),
                FontFace = Library.Fonts.Light,
                Text = "",
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextColor3 = Library.Theme.Text,
                TextTransparency = 0.32,
                ZIndex = Z_UI + 2,
                Active = false,
            })
            bindTheme(metaLabel, { TextColor3 = "Text" }, shellThemed)
            pcall(function()
                metaLabel.Instance.TextTruncate = Enum.TextTruncate.AtEnd
            end)

            local xBtn = Instances:Create("TextButton", {
                Parent = header.Instance,
                Name = "\0",
                AutoButtonColor = false,
                Text = "",
                AnchorPoint = Vector2New(1, 0.5),
                Position = UDim2New(1, 0, 0.5, 0),
                Size = UDim2FromOffset(closeSize, closeSize),
                BackgroundColor3 = Library.Theme.Element,
                BorderSizePixel = 0,
                ZIndex = Z_BTN,
                Active = true,
            })
            bindTheme(xBtn, { BackgroundColor3 = "Element" }, shellThemed)
            Instances:Create("UICorner", {
                Parent = xBtn.Instance,
                CornerRadius = UDimNew(1, 0),
            })
            local xStroke = Instances:Create("UIStroke", {
                Parent = xBtn.Instance,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Thickness = 1,
                Transparency = 0.4,
                Color = Library.Theme.Outline,
            })
            bindTheme(xStroke, { Color = "Outline" }, shellThemed)
            local xIcon = Instances:Create("ImageLabel", {
                Parent = xBtn.Instance,
                Name = "\0",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2New(0.5, 0.5),
                Position = UDim2New(0.5, 0, 0.5, 0),
                Size = UDim2FromOffset(16, 16),
                ZIndex = Z_BTN + 1,
                Active = false,
            })
            Library:SetIcon(xIcon.Instance, "x")
            if xIcon.Instance.Image == "" then
                xBtn.Instance.Text = "×"
                xBtn.Instance.TextSize = 22
                xBtn.Instance.FontFace = Library.Fonts.Medium
                bindTheme(xBtn, { TextColor3 = "Text" }, shellThemed)
            else
                accentFill(xIcon.Instance, shellThemed, -115)
            end
            tactile(xBtn)

            local searchBox
            local searchStroke
            local clearBtn
            if showSearch then
                local searchWrap = Instances:Create("Frame", {
                    Parent = modal.Instance,
                    Name = "\0",
                    Position = UDim2New(0, PAD, 0, PAD + headerH + gapAfterHeader - 2),
                    Size = UDim2New(1, -PAD * 2, 0, searchH),
                    BackgroundColor3 = Library.Theme.Element,
                    BorderSizePixel = 0,
                    ZIndex = Z_UI,
                    Active = true,
                })
                bindTheme(searchWrap, { BackgroundColor3 = "Element" }, shellThemed)
                Instances:Create("UICorner", {
                    Parent = searchWrap.Instance,
                    CornerRadius = UDimNew(0, 10),
                })
                searchStroke = Instances:Create("UIStroke", {
                    Parent = searchWrap.Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Thickness = 1,
                    Transparency = 0.45,
                    Color = Library.Theme.Outline,
                })
                bindTheme(searchStroke, { Color = "Outline" }, shellThemed)

                local searchIcon = Instances:Create("ImageLabel", {
                    Parent = searchWrap.Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2New(0, 0.5),
                    Position = UDim2New(0, 12, 0.5, 0),
                    Size = UDim2FromOffset(16, 16),
                    ImageColor3 = Library.Theme.Text,
                    ImageTransparency = 0.35,
                    ZIndex = Z_UI + 2,
                    Active = false,
                })
                bindTheme(searchIcon, { ImageColor3 = "Text" }, shellThemed)
                Library:SetIcon(searchIcon.Instance, "search")

                searchBox = Instances:Create("TextBox", {
                    Parent = searchWrap.Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2New(0, 0.5),
                    Position = UDim2New(0, 36, 0.5, 0),
                    Size = UDim2New(1, -92, 1, -10),
                    FontFace = Library.Font,
                    Text = "",
                    PlaceholderText = "Search notes",
                    TextSize = touchUi and 15 or 14,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextColor3 = Library.Theme.Text,
                    PlaceholderColor3 = Library.Theme.Text:Lerp(FromRGB(0, 0, 0), 0.45),
                    ClearTextOnFocus = false,
                    TextEditable = true,
                    MultiLine = false,
                    ZIndex = Z_UI + 3,
                    Active = true,
                })
                bindTheme(searchBox, {
                    TextColor3 = "Text",
                    PlaceholderColor3 = function()
                        return Library.Theme.Text:Lerp(FromRGB(0, 0, 0), 0.45)
                    end,
                }, shellThemed)
                pcall(function()
                    searchBox.Instance.Interactable = true
                    searchBox.Instance.Selectable = true
                end)

                clearBtn = Instances:Create("TextButton", {
                    Parent = searchWrap.Instance,
                    Name = "\0",
                    AutoButtonColor = false,
                    Text = "×",
                    FontFace = Library.Fonts.Medium,
                    TextSize = 18,
                    TextColor3 = Library.Theme.Text,
                    TextTransparency = 0.15,
                    AnchorPoint = Vector2New(1, 0.5),
                    Position = UDim2New(1, -6, 0.5, 0),
                    Size = UDim2FromOffset(touchUi and 36 or 30, touchUi and 36 or 30),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Visible = false,
                    ZIndex = Z_UI + 5,
                    Active = true,
                })
                bindTheme(clearBtn, { TextColor3 = "Text" }, shellThemed)
                Instances:Create("UICorner", {
                    Parent = clearBtn.Instance,
                    CornerRadius = UDimNew(1, 0),
                })

                local function focusSearch()
                    pcall(function()
                        searchBox.Instance.Active = true
                        searchBox.Instance.Selectable = true
                        searchBox.Instance.TextEditable = true
                        if searchBox.Instance.Interactable ~= nil then
                            searchBox.Instance.Interactable = true
                        end
                        searchBox.Instance:CaptureFocus()
                    end)
                end

                local function paintSearch(focused)
                    if not searchStroke or not searchStroke.Instance then
                        return
                    end
                    searchStroke.Instance.Color = focused and Library.Theme.Accent or Library.Theme.Outline
                    TweenService:Create(searchStroke.Instance, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Transparency = focused and 0.05 or 0.45,
                    }):Play()
                end

                listen(searchWrap.Instance.InputBegan, function(input)
                    if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
                        return
                    end
                    local hits = Library.Holder.Instance:GetGuiObjectsAtPosition(input.Position.X, input.Position.Y)
                    for _, obj in hits do
                        if obj == clearBtn.Instance then
                            return
                        end
                    end
                    focusSearch()
                end)
                listen(searchBox.Instance.Focused, function()
                    paintSearch(true)
                end)
                listen(searchBox.Instance.FocusLost, function()
                    paintSearch(false)
                end)
            end

            local scroll = Instances:Create("ScrollingFrame", {
                Parent = modal.Instance,
                Name = "\0",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2New(0, PAD, 0, scrollTop),
                Size = UDim2New(1, -PAD * 2, 1, -(scrollTop + scrollBottom)),
                CanvasSize = UDim2New(0, 0, 0, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollBarThickness = touchUi and 5 or 3,
                ScrollBarImageColor3 = Library.Theme.Accent,
                ScrollBarImageTransparency = 0.15,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
                VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
                ScrollingEnabled = true,
                Active = true,
                ZIndex = Z_UI,
            })
            bindTheme(scroll, { ScrollBarImageColor3 = "Accent" }, shellThemed)
            Instances:Create("UIPadding", {
                Parent = scroll.Instance,
                PaddingTop = UDimNew(0, 2),
                PaddingBottom = UDimNew(0, 8),
                PaddingRight = UDimNew(0, 4),
            })
            local scrollLayout = Instances:Create("UIListLayout", {
                Parent = scroll.Instance,
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDimNew(0, 6),
            })

            local emptyLabel = Instances:Create("TextLabel", {
                Parent = modal.Instance,
                Name = "\0",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AnchorPoint = Vector2New(0.5, 0.5),
                Position = UDim2New(0.5, 0, 0.55, 0),
                Size = UDim2New(1, -80, 0, 40),
                FontFace = Library.Fonts.Light,
                Text = "No notes yet",
                TextSize = 14,
                TextColor3 = Library.Theme.Text,
                TextTransparency = 0.4,
                TextWrapped = true,
                Visible = false,
                ZIndex = Z_BTN,
                Active = false,
            })
            bindTheme(emptyLabel, { TextColor3 = "Text" }, shellThemed)

            local sep = Instances:Create("Frame", {
                Parent = modal.Instance,
                Name = "\0",
                AnchorPoint = Vector2New(0, 1),
                Position = UDim2New(0, PAD, 1, -(bottomPad + footerH + 8)),
                Size = UDim2New(1, -PAD * 2, 0, 1),
                BackgroundColor3 = Library.Theme.Outline,
                BackgroundTransparency = 0.35,
                BorderSizePixel = 0,
                ZIndex = Z_UI,
                Active = false,
            })
            bindTheme(sep, { BackgroundColor3 = "Outline" }, shellThemed)

            local footer = Instances:Create("Frame", {
                Parent = modal.Instance,
                Name = "\0",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AnchorPoint = Vector2New(0, 1),
                Position = UDim2New(0, PAD, 1, -bottomPad),
                Size = UDim2New(1, -PAD * 2, 0, footerH),
                ZIndex = Z_BTN,
                Active = true,
            })

            local TAGS = {
                add = { Label = "ADD", Color = FromRGB(92, 214, 146) },
                remove = { Label = "DEL", Color = FromRGB(255, 114, 128) },
                fix = { Label = "FIX", Color = FromRGB(255, 178, 78) },
                note = { Label = "NOTE", Color = FromRGB(176, 170, 204) },
                update = { Label = "UPD", Theme = true },
            }

            local function paintMeta(count)
                local notes = (count == 1) and "1 note" or (tostring(count) .. " notes")
                if baseSubtitle ~= "" then
                    metaLabel.Instance.Text = baseSubtitle .. "   ·   " .. notes
                else
                    metaLabel.Instance.Text = notes
                end
            end

            local function clearRows()
                detachList(rowThemed)
                local kill = {}
                for _, child in scroll.Instance:GetChildren() do
                    if child:IsA("Frame") then
                        TableInsert(kill, child)
                    end
                end
                for _, child in kill do
                    child:Destroy()
                end
                table.clear(rowRefs)
            end

            local function createRow(entry, order)
                local kind = entry.kind
                local headerRow = kind == "version" or kind == "section"
                local tag = TAGS[kind]
                local frame = Instances:Create("Frame", {
                    Parent = scroll.Instance,
                    Name = "\0",
                    BackgroundTransparency = tag and 0.06 or 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = order,
                    ZIndex = Z_UI + 1,
                    Active = false,
                })
                local rowHost = frame.Instance
                if tag then
                    frame.Instance.ClipsDescendants = true
                    bindTheme(frame, { BackgroundColor3 = "Element" }, rowThemed)
                    Instances:Create("UICorner", {
                        Parent = frame.Instance,
                        CornerRadius = UDimNew(0, 10),
                    })
                    local cardStroke = Instances:Create("UIStroke", {
                        Parent = frame.Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Thickness = 1,
                        Transparency = 0.78,
                        Color = Library.Theme.Outline,
                    })
                    bindTheme(cardStroke, { Color = "Outline" }, rowThemed)

                    local accent = tag.Color or Library.Theme.Accent
                    local bar = Instances:Create("Frame", {
                        Parent = frame.Instance,
                        Name = "\0",
                        BorderSizePixel = 0,
                        Position = UDim2New(0, 0, 0, 0),
                        Size = UDim2New(0, 3, 1, 0),
                        BackgroundColor3 = accent,
                        ZIndex = Z_UI + 3,
                        Active = false,
                    })
                    if tag.Theme then
                        bindTheme(bar, { BackgroundColor3 = "Accent" }, rowThemed)
                    end

                    rowHost = Instances:Create("Frame", {
                        Parent = frame.Instance,
                        Name = "\0",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Position = UDim2New(0, 12, 0, 0),
                        Size = UDim2New(1, -18, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        ZIndex = Z_UI + 2,
                        Active = false,
                    }).Instance
                end
                local topPad = 2
                if kind == "version" and order > 1 then
                    topPad = 12
                elseif kind == "section" then
                    topPad = 8
                elseif tag then
                    topPad = 9
                end
                Instances:Create("UIPadding", {
                    Parent = rowHost,
                    PaddingTop = UDimNew(0, topPad),
                    PaddingBottom = UDimNew(0, tag and 9 or 2),
                    PaddingLeft = UDimNew(0, tag and 2 or (kind == "bullet" and 8 or 2)),
                    PaddingRight = UDimNew(0, tag and 8 or 4),
                })
                Instances:Create("UIListLayout", {
                    Parent = rowHost,
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDimNew(0, tag and 5 or 0),
                })

                if tag then
                    local accent = tag.Color or Library.Theme.Accent
                    local chip = Instances:Create("TextLabel", {
                        Parent = rowHost,
                        Name = "\0",
                        BackgroundColor3 = accent,
                        BackgroundTransparency = 0.86,
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2New(0, 0, 0, 16),
                        FontFace = Library.Fonts.Bold,
                        Text = tag.Label,
                        TextSize = 10,
                        TextColor3 = accent,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        ZIndex = Z_UI + 3,
                        LayoutOrder = 1,
                        Active = false,
                    })
                    Instances:Create("UICorner", {
                        Parent = chip.Instance,
                        CornerRadius = UDimNew(1, 0),
                    })
                    Instances:Create("UIPadding", {
                        Parent = chip.Instance,
                        PaddingLeft = UDimNew(0, 8),
                        PaddingRight = UDimNew(0, 8),
                    })
                    local chipStroke = Instances:Create("UIStroke", {
                        Parent = chip.Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Thickness = 1,
                        Transparency = 0.35,
                        Color = accent,
                    })
                    if tag.Theme then
                        bindTheme(chip, { TextColor3 = "Accent", BackgroundColor3 = "Accent" }, rowThemed)
                        bindTheme(chipStroke, { Color = "Accent" }, rowThemed)
                    end
                end

                local shown = entry.text
                if kind == "bullet" then
                    shown = "•  " .. shown
                end
                local label = Instances:Create("TextLabel", {
                    Parent = rowHost,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(1, -1, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    FontFace = kind == "version" and Library.Fonts.ExtraBold or (kind == "section" and Library.Fonts.Medium or Library.Fonts.Light),
                    Text = kind == "section" and string.upper(shown) or shown,
                    TextSize = kind == "version" and (touchUi and 18 or 17) or (kind == "section" and 12 or (touchUi and 15 or 14)),
                    TextWrapped = true,
                    RichText = false,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    TextTransparency = kind == "section" and 0.28 or (tag and 0 or 0.08),
                    TextColor3 = FromRGB(255, 255, 255),
                    LayoutOrder = 2,
                    ZIndex = Z_UI + 2,
                    Active = false,
                })
                if kind == "version" then
                    accentFill(label.Instance, rowThemed, -90)
                else
                    bindTheme(label, { TextColor3 = "Text" }, rowThemed)
                end

                lift(frame.Instance, Z_UI + 1)
                TableInsert(rowRefs, {
                    frame = frame.Instance,
                    entry = entry,
                    header = headerRow,
                })
            end

            local function applyFilter(query)
                query = StringLower(trim(query))
                local visible = {}
                if query == "" then
                    for index = 1, #rowRefs do
                        visible[index] = true
                    end
                else
                    local lastVersion = nil
                    local lastSection = nil
                    for index, row in rowRefs do
                        local kind = row.entry.kind
                        if kind == "version" then
                            lastVersion = index
                            lastSection = nil
                        elseif kind == "section" then
                            lastSection = index
                        end
                        if StringFind(row.entry.search or "", query, 1, true) then
                            visible[index] = true
                            if lastVersion then
                                visible[lastVersion] = true
                            end
                            if lastSection and lastSection ~= index then
                                visible[lastSection] = true
                            end
                            if kind == "version" or kind == "section" then
                                for inner = index + 1, #rowRefs do
                                    local nextKind = rowRefs[inner].entry.kind
                                    if nextKind == "version" or (kind == "section" and nextKind == "section") then
                                        break
                                    end
                                    visible[inner] = true
                                end
                            end
                        end
                    end
                end

                local any = false
                local notes = 0
                for index, row in rowRefs do
                    local on = visible[index] == true
                    row.frame.Visible = on
                    if on then
                        any = true
                        if not row.header then
                            notes = notes + 1
                        end
                    end
                end
                emptyLabel.Instance.Text = (#rowRefs == 0) and "No notes yet" or "Nothing matches"
                emptyLabel.Instance.Visible = not any
                paintMeta(notes)
                scroll.Instance.CanvasPosition = Vector2New(0, 0)
            end

            local function render(list)
                clearRows()
                for index, entry in list do
                    createRow(entry, index)
                end
                local query = ""
                if searchBox and searchBox.Instance then
                    query = searchBox.Instance.Text or ""
                end
                applyFilter(query)
            end

            if searchBox then
                listen(searchBox.Instance.Changed, function(prop)
                    if prop == "Text" then
                        local has = searchBox.Instance.Text ~= ""
                        if clearBtn then
                            clearBtn.Instance.Visible = has
                            clearBtn.Instance.Active = has
                        end
                        applyFilter(searchBox.Instance.Text)
                    end
                end)
            end

            local function cleanup()
                if cleaned then
                    return
                end
                cleaned = true
                for _, conn in conns do
                    pcall(function()
                        conn:Disconnect()
                    end)
                end
                table.clear(conns)
                detachList(shellThemed)
                detachList(rowThemed)
                if Library and Library._changelog == api then
                    Library._changelog = nil
                end
            end

            local function hide()
                if cleaned or closing then
                    return
                end
                closing = true
                local info = TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
                pcall(function()
                    TweenService:Create(scale, info, { Scale = 0.97 }):Play()
                    TweenService:Create(backdrop.Instance, info, { BackgroundTransparency = 1 }):Play()
                end)
                task.delay(0.17, function()
                    local spec = Data.Notification
                    local shouldTell = api._silent ~= true and Data.Notifications ~= false and type(spec) == "table"
                    local titleNote = spec and (spec.Title or spec.title)
                    local bodyNote = spec and (spec.Content or spec.Description or spec.content)
                    local durationNote = spec and (spec.Duration or spec.Time)
                    if layer.Instance and layer.Instance.Parent then
                        layer.Instance:Destroy()
                    else
                        cleanup()
                    end
                    if shouldTell and Library and Library.Notification then
                        task.defer(function()
                            if Library and Library.Notification then
                                Library:Notification({
                                    Title = titleNote or "Changelog",
                                    Description = bodyNote or "The changelog has been closed",
                                    Duration = durationNote or 3,
                                })
                            end
                        end)
                    end
                end)
            end

            local function flashLabel(label, message)
                if not label then
                    return
                end
                local previous = label.Text
                label.Text = message
                task.delay(1.15, function()
                    if label.Parent and label.Text == message then
                        label.Text = previous
                    end
                end)
            end

            local function runButton(def, label)
                if def.Close then
                    hide()
                    return
                end
                if type(def.Callback) == "function" then
                    Library:SafeCall(def.Callback)
                end
                local clip = def.Clipboard
                if type(clip) ~= "string" or clip == "" then
                    return
                end
                local copied = false
                pcall(function()
                    if setclipboard then
                        setclipboard(clip)
                        copied = true
                    elseif toclipboard then
                        toclipboard(clip)
                        copied = true
                    end
                end)
                local pack = Data.AltbuttonNotification
                if copied then
                    local spec = pack and pack.Success
                    flashLabel(label, "Copied")
                    pushNotice(spec and spec.Title or "Copied", spec and (spec.Content or spec.Description) or "Copied to clipboard.", spec and spec.Duration or 3)
                else
                    local spec = pack and pack.Failure
                    flashLabel(label, "No clipboard")
                    pushNotice(spec and spec.Title or "Clipboard", spec and (spec.Content or spec.Description) or "Clipboard is not available on this executor.", spec and spec.Duration or 4)
                end
            end

            local buttonCount = #buttons
            local buttonHost = footer.Instance
            if buttonCount > 3 then
                local scroller = Instances:Create("ScrollingFrame", {
                    Parent = footer.Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(1, 0, 1, 0),
                    CanvasSize = UDim2New(0, 0, 0, 0),
                    AutomaticCanvasSize = Enum.AutomaticSize.X,
                    ScrollBarThickness = 0,
                    ScrollingDirection = Enum.ScrollingDirection.X,
                    ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
                    Active = true,
                    ZIndex = Z_BTN,
                })
                buttonHost = Instances:Create("Frame", {
                    Parent = scroller.Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 1, 0),
                    ZIndex = Z_BTN,
                }).Instance
                Instances:Create("UIListLayout", {
                    Parent = buttonHost,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDimNew(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                })
            else
                Instances:Create("UIListLayout", {
                    Parent = footer.Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDimNew(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                })
            end

            for index, def in buttons do
                local wide = buttonCount > 3
                local btn = Instances:Create("TextButton", {
                    Parent = buttonHost,
                    Name = "\0",
                    AutoButtonColor = false,
                    Text = "",
                    BorderSizePixel = 0,
                    LayoutOrder = index,
                    Size = wide and UDim2FromOffset(156, footerH) or UDim2New(1 / buttonCount, buttonCount > 1 and -8 or 0, 1, 0),
                    BackgroundColor3 = def.Primary and FromRGB(255, 255, 255) or Library.Theme.Element,
                    ClipsDescendants = true,
                    ZIndex = Z_BTN,
                    Active = true,
                })
                if def.Primary then
                    accentFill(btn.Instance, shellThemed, 18)
                else
                    bindTheme(btn, { BackgroundColor3 = "Element" }, shellThemed)
                    local stroke = Instances:Create("UIStroke", {
                        Parent = btn.Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Thickness = 1,
                        Transparency = 0.35,
                        Color = Library.Theme.Outline,
                    })
                    bindTheme(stroke, { Color = "Outline" }, shellThemed)
                end
                Instances:Create("UICorner", {
                    Parent = btn.Instance,
                    CornerRadius = UDimNew(0, 8),
                })

                local hasIcon = false
                if def.Icon and not def.Close then
                    local icon = Instances:Create("ImageLabel", {
                        Parent = btn.Instance,
                        Name = "\0",
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2New(0, 0.5),
                        Position = UDim2New(0, 12, 0.5, 0),
                        Size = UDim2FromOffset(16, 16),
                        ZIndex = Z_BTN + 2,
                        Active = false,
                        ImageColor3 = def.Primary and readableOnAccent() or FromRGB(255, 255, 255),
                    })
                    Library:SetIcon(icon.Instance, def.Icon)
                    if icon.Instance.Image == "" then
                        icon:Clean()
                    else
                        hasIcon = true
                        if def.Primary then
                            bindTheme(icon, { ImageColor3 = function()
                                return readableOnAccent()
                            end }, shellThemed)
                        else
                            accentFill(icon.Instance, shellThemed, -115)
                        end
                    end
                end

                local label = Instances:Create("TextLabel", {
                    Parent = btn.Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Position = UDim2New(0, hasIcon and 32 or 8, 0, 0),
                    Size = UDim2New(1, hasIcon and -40 or -16, 1, 0),
                    FontFace = def.Primary and Library.Fonts.Bold or Library.Fonts.Medium,
                    Text = def.Name,
                    TextSize = touchUi and 15 or 14,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    TextColor3 = def.Primary and readableOnAccent() or Library.Theme.Text,
                    ZIndex = Z_BTN + 2,
                    Active = false,
                })
                if def.Primary then
                    bindTheme(label, { TextColor3 = function()
                        return readableOnAccent()
                    end }, shellThemed)
                else
                    bindTheme(label, { TextColor3 = "Text" }, shellThemed)
                end
                pcall(function()
                    label.Instance.TextTruncate = Enum.TextTruncate.AtEnd
                end)
                tactile(btn)
                bindPress(btn, function()
                    runButton(def, label.Instance)
                end)
                lift(btn.Instance, Z_BTN)
            end

            if clearBtn then
                bindPress(clearBtn, function()
                    searchBox.Instance.Text = ""
                    pcall(function()
                        searchBox.Instance:ReleaseFocus()
                    end)
                end)
            end

            bindPress(xBtn, hide)
            bindPress(backdrop, hide)

            listen(UserInputService.InputBegan, function(input)
                if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.ButtonB then
                    hide()
                end
            end)
            listen(layer.Instance.Destroying, cleanup)

            function api.Hide()
                hide()
            end

            function api.Destroy()
                api._silent = true
                closing = true
                cleanup()
                if layer.Instance and layer.Instance.Parent then
                    layer.Instance:Destroy()
                end
            end

            function api.IsOpen()
                return not cleaned and layer.Instance ~= nil and layer.Instance.Parent ~= nil
            end

            function api.SetText(value)
                if cleaned then
                    return
                end
                if type(value) == "table" then
                    render(normalizeEntries(value))
                else
                    render(parseChangelog(value))
                end
            end

            function api.SetSubtitle(text)
                if cleaned then
                    return
                end
                baseSubtitle = tostring(text or "")
                local query = ""
                if searchBox and searchBox.Instance then
                    query = searchBox.Instance.Text or ""
                end
                applyFilter(query)
            end

            render(entries)
            lift(xBtn.Instance, Z_BTN)
            if clearBtn then
                lift(clearBtn.Instance, Z_UI + 5)
            end

            if Data.Remember ~= false then
                seen[seenPath] = seenValue
                pcall(function()
                    local folder, path = seenFile()
                    if not isfolder(Library.Folders.Directory) then
                        makefolder(Library.Folders.Directory)
                    end
                    if not isfolder(folder) then
                        makefolder(folder)
                    end
                    writefile(path, seenValue)
                end)
            end

            TweenService:Create(scale, TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Scale = 1 }):Play()
            TweenService:Create(backdrop.Instance, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 0.46,
            }):Play()

            Library._changelog = api
            return api
        end

        Library.ShowChangelog = Library.Changelog

        -- Visual renderers own their Instances, connections and tweens for the current step.
        Library.WhatsNew = function(self, window, spec)
            local host = window and window.Items and window.Items.MainFrame and window.Items.MainFrame.Instance
            local holder = self.Holder and self.Holder.Instance
            local steps = type(spec) == "table" and spec.Steps
            if self._unloaded or not host or not host.Parent or not host.Visible or not window.IsOpen
                or not holder or not holder.Parent or type(steps) ~= "table" or #steps == 0 then return nil end
            if self._whatsNew then self._whatsNew.Destroy() end

            local function resources()
                return { connections = {}, themed = {}, tweens = {}, alive = true }
            end
            local shell = resources()
            local stepScope, page, columns, copy, visual, title, actionLayout
            local index, requested = 1, 1
            local closed, reason = false, nil
            local api = { Window = window }

            local function create(scope, parent, class, properties, theme)
                local element = InstanceNew(class)
                if element:IsA("GuiObject") then
                    element.BorderSizePixel = 0
                end
                for key, value in pairs(properties) do element[key] = value end
                if theme then
                    self:AddToTheme({ Instance = element }, theme)
                    scope.themed[element] = true
                end
                element.Parent = parent
                return element
            end

            local function connect(scope, signal, callback)
                table.insert(scope.connections, signal:Connect(callback))
            end

            local function cancelTween(scope, element)
                local entry = scope.tweens[element]
                if not entry then return end
                scope.tweens[element] = nil
                entry.connection:Disconnect()
                entry.tween:Cancel()
                entry.tween:Destroy()
            end

            local function animate(scope, element, duration, goals, delay, onComplete)
                if not scope.alive then return end
                cancelTween(scope, element)
                local tween = TweenService:Create(element,
                    TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, delay or 0), goals)
                local entry = { tween = tween }
                scope.tweens[element] = entry
                entry.connection = tween.Completed:Connect(function(state)
                    if scope.tweens[element] ~= entry then return end
                    scope.tweens[element] = nil
                    entry.connection:Disconnect()
                    tween:Destroy()
                    if scope.alive and state == Enum.PlaybackState.Completed and onComplete then onComplete() end
                end)
                tween:Play()
            end

            local function clear(scope)
                scope.alive = false
                for _, connection in ipairs(scope.connections) do connection:Disconnect() end
                for element in pairs(scope.tweens) do cancelTween(scope, element) end
                for element in pairs(scope.themed) do self.ThemeMap[element] = nil end
                local items, count = self.ThemeItems, 0
                for _, entry in ipairs(items) do
                    if not scope.themed[entry.Item] then
                        count += 1
                        items[count] = entry
                    end
                end
                for i = #items, count + 1, -1 do items[i] = nil end
                table.clear(scope.connections)
                table.clear(scope.themed)
            end

            local function round(scope, parent, radius)
                create(scope, parent, "UICorner", { CornerRadius = UDimNew(0, radius) })
            end

            local function frame(scope, parent, name, color, class)
                return create(scope, parent, class or "Frame", { Name = name, BackgroundTransparency = color and 0 or 1 },
                    color and { BackgroundColor3 = color })
            end

            local function stroke(scope, parent, alpha, color)
                return create(scope, parent, "UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Thickness = 1, Transparency = alpha }, { Color = color or "Outline" })
            end

            local function label(scope, parent, text, size, font)
                return create(scope, parent, "TextLabel", {
                    Text = text, TextSize = size, FontFace = font or self.Font,
                    BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, LineHeight = 1.12,
                    Size = UDim2New(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
                }, { TextColor3 = "Text" })
            end

            local function list(scope, parent, gap)
                return create(scope, parent, "UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDimNew(0, gap),
                })
            end

            local function button(scope, parent, name, primary, callback)
                local control = create(scope, parent, "TextButton", {
                    Name = name, Text = name, TextSize = 14, FontFace = self.Fonts.SemiBold,
                    AutoButtonColor = false, Selectable = true, Active = true,
                }, {
                    BackgroundColor3 = primary and "Accent" or "Element",
                    TextColor3 = primary and function()
                        local color = self.Theme.Accent
                        local luminance = color.R * 0.213 + color.G * 0.715 + color.B * 0.072
                        return luminance > 0.56 and FromRGB(14, 20, 29) or FromRGB(255, 255, 255)
                    end or "Text",
                })
                round(scope, control, 10)
                local outline = stroke(scope, control, primary and 0.75 or 0.46, primary and "Text" or "Outline")
                local gloss = frame(scope, control, "Interaction", "Text")
                gloss.Size, gloss.BackgroundTransparency = UDim2New(1, 0, 1, 0), 1
                round(scope, gloss, 10)
                local scale = create(scope, control, "UIScale", { Scale = 1 })
                local hover, pressed = false, false
                local function paint()
                    local hot = control.Interactable and hover
                    local down = control.Interactable and pressed
                    animate(scope, gloss, 0.12, { BackgroundTransparency = down and 0.85 or hot and 0.93 or 1 })
                    animate(scope, scale, 0.12, { Scale = down and 0.965 or 1 })
                    animate(scope, outline, 0.12, { Transparency = hot and 0.24 or primary and 0.75 or 0.46 })
                end
                connect(scope, control.MouseEnter, function() hover = true; paint() end)
                connect(scope, control.MouseLeave, function() hover, pressed = false, false; paint() end)
                connect(scope, control.SelectionGained, function() hover = true; paint() end)
                connect(scope, control.SelectionLost, function() hover, pressed = false, false; paint() end)
                connect(scope, control.InputBegan, function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        pressed = true
                        paint()
                    end
                end)
                connect(scope, control.InputEnded, function()
                    if pressed then pressed = false; paint() end
                end)
                connect(scope, control.Activated, function()
                    pressed = false
                    paint()
                    if not closed and not reason then callback() end
                end)
                return control
            end

            local layer = create(shell, nil, "ScreenGui", {
                Name = "MentalityWhatsNew", DisplayOrder = holder.DisplayOrder + 1,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling, ScreenInsets = holder.ScreenInsets,
                ResetOnSpawn = false,
            })
            create(shell, layer, "TextButton", {
                Name = "WhatsNewOverlay", Size = UDim2New(1, 0, 1, 0), Text = "", Active = true,
                Selectable = false, AutoButtonColor = false, ZIndex = 1,
                BackgroundTransparency = 1,
            })
            local space = frame(shell, layer, "SafeContent")
            space.ZIndex, space.Size = 2, UDim2New(1, 0, 1, 0)
            local panel = frame(shell, space, "WhatsNewPanel", "Background", "CanvasGroup")
            panel.Active, panel.GroupTransparency = true, 1
            panel.AnchorPoint, panel.Position = Vector2New(0.5, 0.5), UDim2New(0.5, 0, 0.5, 10)
            round(shell, panel, 18)
            stroke(shell, panel, 0.18)

            local header = frame(shell, panel, "Header", "Section Background")
            local iconPlate = frame(shell, header, "TourIcon", function()
                return self.Theme.Element:Lerp(self.Theme.Accent, 0.16)
            end)
            round(shell, iconPlate, 10)
            local headerIcon = create(shell, iconPlate, "ImageLabel", {
                BackgroundTransparency = 1, AnchorPoint = Vector2New(0.5, 0.5),
                Position = UDim2New(0.5, 0, 0.5, 0), Size = UDim2FromOffset(20, 20),
            }, { ImageColor3 = "Accent" })
            self:SetIcon(headerIcon, "sparkles")
            local heading = label(shell, header, spec.Title or "What's New", 16, self.Fonts.SemiBold)
            heading.AutomaticSize, heading.TextYAlignment = Enum.AutomaticSize.None, Enum.TextYAlignment.Center
            local accentLine = frame(shell, header, "HeaderRule", "Accent")
            accentLine.Position, accentLine.Size = UDim2New(0, 0, 1, -1), UDim2New(1, 0, 0, 1)
            create(shell, accentLine, "UIGradient", { Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.23), NumberSequenceKeypoint.new(0.55, 0.76),
                NumberSequenceKeypoint.new(1, 1),
            }) })

            local body = create(shell, panel, "ScrollingFrame", {
                Name = "WhatsNewContent", BackgroundTransparency = 1, ScrollBarThickness = 4,
                CanvasSize = UDim2FromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollingDirection = Enum.ScrollingDirection.Y, ClipsDescendants = true, Active = true,
            }, { ScrollBarImageColor3 = "Accent" })
            local footer = frame(shell, panel, "WhatsNewFooter", "Section Background")
            local indicator = label(shell, footer, "", 12, self.Fonts.Medium)
            indicator.Name, indicator.TextXAlignment = "StepIndicator", Enum.TextXAlignment.Right
            indicator.AutomaticSize, indicator.TextYAlignment = Enum.AutomaticSize.None, Enum.TextYAlignment.Center
            local rail = frame(shell, footer, "Progress")
            local progress = {}
            for i = 1, #steps do
                local track = frame(shell, rail, "Step", function()
                    return self.Theme.Outline:Lerp(self.Theme.Accent, 0.17)
                end)
                track.Position = UDim2New((i - 1) / #steps, 0, 0, 0)
                track.Size = UDim2New(1 / #steps, -3, 1, 0)
                round(shell, track, 4)
                local fill = frame(shell, track, "Fill", "Accent")
                fill.Size = UDim2New(0, 0, 1, 0)
                round(shell, fill, 4)
                progress[i] = fill
            end

            local function destroy(alreadyDestroying)
                if closed then return end
                closed = true
                if self._whatsNew == api then self._whatsNew = nil end
                if stepScope then clear(stepScope) end
                clear(shell)
                if not alreadyDestroying then layer:Destroy() end
                if reason and type(spec.OnClose) == "function" then self:SafeCall(spec.OnClose, reason) end
            end

            function api.Destroy() destroy(false) end
            function api.IsOpen() return not closed end

            local function exit(nextReason)
                if closed or reason then return end
                reason = nextReason
                if stepScope then clear(stepScope); stepScope = nil end
                animate(shell, panel, 0.16, { GroupTransparency = 1, Position = UDim2New(0.5, 0, 0.5, 8) },
                    nil, function() destroy(false) end)
            end

            local navigate
            local skip = button(shell, header, "Skip", false, function() exit("skip") end)
            skip.AnchorPoint = Vector2New(1, 0.5)
            local back = button(shell, footer, "Back", false, function() navigate(requested - 1) end)
            local nextButton = button(shell, footer, "Next", true, function()
                if index == #steps and requested == index then exit("done") else navigate(requested + 1) end
            end)
            nextButton.AnchorPoint = Vector2New(1, 0)

            local function fit()
                if closed then return end
                local bounds = layer.AbsoluteSize
                if bounds.X < 1 or bounds.Y < 1 then return end
                local usableY = bounds.Y
                if UserInputService.OnScreenKeyboardVisible then
                    local keyboardY = UserInputService.OnScreenKeyboardPosition.Y
                    local inset = GuiService:GetGuiInset()
                    local top = keyboardY > 0 and keyboardY - layer.AbsolutePosition.Y - inset.Y
                        or bounds.Y - UserInputService.OnScreenKeyboardSize.Y
                    usableY = math.clamp(top, 1, bounds.Y)
                end
                space.Size = UDim2New(1, 0, 0, usableY)

                local width = math.max(1, math.min(bounds.X - 24, IsMobile and 720 or 920))
                local compact = IsMobile or width < 690
                local low = usableY < 325
                local pad, head, foot = compact and 14 or 24, low and 51 or 64, low and 67 or 79
                local step = steps[index]
                local desiredHeight = compact and 650 or step.Visual and 492 or 430
                local height = math.max(1, math.min(desiredHeight, usableY - (low and 10 or 24)))
                panel.Size = UDim2FromOffset(width, height)
                header.Size = UDim2New(1, 0, 0, head)
                iconPlate.AnchorPoint, iconPlate.Position = Vector2New(0, 0.5), UDim2New(0, pad, 0.5, 0)
                iconPlate.Size = UDim2FromOffset(36, 36)
                heading.Position, heading.Size = UDim2FromOffset(pad + 47, 0), UDim2New(1, -pad * 2 - 119, 1, 0)
                heading.TextSize = compact and 14 or 16
                skip.Position, skip.Size = UDim2New(1, -pad, 0.5, 0), UDim2FromOffset(64, 44)
                body.Position = UDim2FromOffset(pad, head + (low and 5 or 14))
                body.Size = UDim2New(1, -2 * pad, 0, math.max(1, height - head - foot - (low and 8 or 22)))
                footer.Position, footer.Size = UDim2New(0, 0, 1, -foot), UDim2New(1, 0, 0, foot)
                local labelY = low and 1 or 5
                indicator.Position, indicator.Size = UDim2New(1, -pad - 79, 0, labelY), UDim2FromOffset(79, 17)
                rail.Position, rail.Size = UDim2FromOffset(pad, labelY + 6), UDim2New(1, -2 * pad - 89, 0, 5)
                local buttonWidth, buttonY = compact and 92 or 106, low and 20 or 26
                back.Position, back.Size = UDim2FromOffset(pad, buttonY), UDim2FromOffset(buttonWidth, 44)
                nextButton.Position, nextButton.Size = UDim2New(1, -pad, 0, buttonY), UDim2FromOffset(buttonWidth, 44)
                if not page then return end

                local gap = compact and 14 or 22
                columns.Padding = UDimNew(0, gap)
                columns.FillDirection = compact and Enum.FillDirection.Vertical or Enum.FillDirection.Horizontal
                columns.VerticalAlignment = compact and Enum.VerticalAlignment.Top or Enum.VerticalAlignment.Center
                title.TextSize = compact and 25 or 34
                copy.Size = visual and not compact and UDim2New(0.42, -gap / 2, 0, 0) or UDim2New(1, 0, 0, 0)
                if actionLayout then
                    local pageWidth = width - 2 * pad - 7
                    local copyWidth = visual and not compact and (pageWidth * 0.42 - gap / 2) or pageWidth
                    actionLayout.FillDirection = copyWidth >= 296 and Enum.FillDirection.Horizontal
                        or Enum.FillDirection.Vertical
                end
                if visual then
                    local visualHeight = compact and math.clamp((width - 2 * pad) * 0.68, 190, 320)
                        or math.clamp(height - head - foot - 25, 200, 330)
                    visual.Size = UDim2New(compact and 1 or 0.58, compact and 0 or -gap / 2, 0,
                        step.Visual and math.floor(visualHeight) or 0)
                end
            end

            local function revealText(scope, text, delay, alpha)
                text.TextTransparency = 1
                animate(scope, text, 0.17, { TextTransparency = alpha or 0 }, delay)
            end

            local function buildCards(scope, parent, cards)
                parent.AutomaticSize = Enum.AutomaticSize.Y
                list(scope, parent, 8)
                for i, data in ipairs(cards) do
                    local card = frame(scope, parent, data.Title, "Element")
                    card.LayoutOrder, card.Size, card.AutomaticSize = i, UDim2New(1, 0, 0, 0), Enum.AutomaticSize.Y
                    round(scope, card, 11)
                    local outline = stroke(scope, card, 1)
                    create(scope, card, "UIPadding", {
                        PaddingTop = UDimNew(0, 11), PaddingBottom = UDimNew(0, 11),
                        PaddingLeft = UDimNew(0, 11), PaddingRight = UDimNew(0, 12),
                    })
                    local tile = frame(scope, card, "IconTile", function()
                        return self.Theme["Section Background"]:Lerp(self.Theme.Accent, 0.12)
                    end)
                    tile.Size, tile.BackgroundTransparency = UDim2FromOffset(34, 34), 1
                    round(scope, tile, 8)
                    local icon = create(scope, tile, "ImageLabel", {
                        BackgroundTransparency = 1, ImageTransparency = 1, Position = UDim2FromOffset(8, 8),
                        Size = UDim2FromOffset(18, 18),
                    }, { ImageColor3 = "Accent" })
                    self:SetIcon(icon, data.Icon)
                    local words = frame(scope, card, "CardCopy")
                    words.Position, words.Size = UDim2FromOffset(45, 0), UDim2New(1, -45, 0, 0)
                    words.AutomaticSize = Enum.AutomaticSize.Y
                    list(scope, words, 4)
                    local name = label(scope, words, data.Title, 14, self.Fonts.SemiBold)
                    name.LayoutOrder = 1
                    local note = label(scope, words, data.Text, 13)
                    note.LayoutOrder = 2
                    local delay = 0.08 + (i - 1) * 0.045
                    card.BackgroundTransparency = 1
                    animate(scope, card, 0.18, { BackgroundTransparency = 0 }, delay)
                    animate(scope, outline, 0.18, { Transparency = 0.56 }, delay)
                    animate(scope, tile, 0.18, { BackgroundTransparency = 0 }, delay)
                    animate(scope, icon, 0.18, { ImageTransparency = 0 }, delay)
                    revealText(scope, name, delay + 0.015)
                    revealText(scope, note, delay + 0.03, 0.15)
                end
            end

            local function render(target, direction)
                if closed or reason then return end
                if stepScope then clear(stepScope); page:Destroy() end
                local step, scope = steps[target], resources()
                stepScope, index, requested, visual, actionLayout = scope, target, target, nil, nil
                page = frame(scope, body, "StepBody", nil, "CanvasGroup")
                page.Size, page.AutomaticSize = UDim2New(1, -7, 0, 0), Enum.AutomaticSize.Y
                page.Position, page.GroupTransparency = UDim2FromOffset(9 * direction, 0), 0.45
                columns = list(scope, page, 20)
                copy = frame(scope, page, "Copy")
                copy.LayoutOrder, copy.AutomaticSize = 1, Enum.AutomaticSize.Y
                list(scope, copy, 12)
                title = label(scope, copy, step.Title, 34, self.Fonts.SemiBold)
                title.Name, title.LayoutOrder = "StepTitle", 1
                local summary = label(scope, copy, step.Text, 15)
                summary.Name, summary.LayoutOrder = "StepDescription", 2
                summary.LineHeight = 1.19
                revealText(scope, title, 0.025)
                revealText(scope, summary, 0.075, 0.12)
                local actionText = index == #steps and spec.ActionText
                if step.LinkText or actionText then
                    local actions = frame(scope, copy, "StepActions")
                    actions.LayoutOrder, actions.Size, actions.AutomaticSize = 3, UDim2New(1, 0, 0, 0), Enum.AutomaticSize.Y
                    actionLayout = list(scope, actions, 8)
                    if step.LinkText then
                        local link = button(scope, actions, step.LinkText, false, function() exit("link") end)
                        link.LayoutOrder, link.Size, link.TextWrapped = 1, UDim2FromOffset(144, 44), true
                    end
                    if actionText then
                        local action = button(scope, actions, actionText, false, function() exit("action") end)
                        action.LayoutOrder, action.Size, action.TextWrapped = 2, UDim2FromOffset(144, 44), true
                    end
                end

                if step.Visual or step.Cards then
                    visual = frame(scope, page, "Visual")
                    visual.LayoutOrder = 2
                    if step.Visual then
                        self:SafeCall(step.Visual, visual, {
                            Create = function(parent, class, properties, theme) return create(scope, parent, class, properties, theme) end,
                            On = function(signal, callback) connect(scope, signal, callback) end,
                            Animate = function(item, duration, goals, delay) animate(scope, item, duration, goals, delay) end,
                            Theme = self.Theme,
                        })
                    else
                        buildCards(scope, visual, step.Cards)
                    end
                end

                back.Interactable, back.Selectable = index > 1, index > 1
                back.TextTransparency = index > 1 and 0 or 0.5
                nextButton.Text = index == #steps and "Done" or "Next"
                nextButton.Name = nextButton.Text
                indicator.Text = ("Step %d of %d"):format(index, #steps)
                for i, fill in ipairs(progress) do
                    local size = UDim2New(i <= index and 1 or 0, 0, 1, 0)
                    animate(shell, fill, 0.24, { Size = size })
                end
                fit()
                body.CanvasPosition = Vector2.zero
                animate(scope, page, 0.23, { GroupTransparency = 0, Position = UDim2FromOffset(0, 0) })
            end

            navigate = function(target)
                if closed or reason or not window.IsOpen or target < 1 or target > #steps or target == requested then return end
                requested = target
                if target == index then
                    animate(stepScope, page, 0.13, { GroupTransparency = 0, Position = UDim2FromOffset(0, 0) })
                    return
                end
                local direction = target > index and 1 or -1
                animate(stepScope, page, 0.095, { GroupTransparency = 1, Position = UDim2FromOffset(-7 * direction, 0) },
                    nil, function()
                        if requested == target then render(target, direction) end
                    end)
            end

            self._whatsNew = api
            connect(shell, layer.Destroying, function() destroy(true) end)
            connect(shell, layer:GetPropertyChangedSignal("AbsoluteSize"), fit)
            connect(shell, host:GetPropertyChangedSignal("Visible"), function()
                if not host.Visible then api.Destroy() end
            end)
            connect(shell, host.Destroying, api.Destroy)
            connect(shell, holder.Destroying, api.Destroy)
            connect(shell, holder:GetPropertyChangedSignal("Enabled"), function()
                if not holder.Enabled then api.Destroy() end
            end)
            for _, property in ipairs({ "OnScreenKeyboardVisible", "OnScreenKeyboardPosition", "OnScreenKeyboardSize" }) do
                connect(shell, UserInputService:GetPropertyChangedSignal(property), fit)
            end
            connect(shell, UserInputService.InputBegan, function(input)
                if input.KeyCode == Enum.KeyCode.Escape then exit("dismiss") end
            end)
            layer.Parent = holder.Parent
            render(1, 1)
            animate(shell, panel, 0.24, { GroupTransparency = 0, Position = UDim2New(0.5, 0, 0.5, 0) })
            return api
        end

        Library.CreateChangelogDialog = function(self, Data)
            if self ~= Library then
                Data = self
            end
            if type(Data) ~= "table" then
                Data = { ChangelogText = tostring(Data or "") }
            else
                Data = TableClone(Data)
            end
            if Data.Notifications == nil then
                Data.Notifications = true
            end
            if Data.Search == nil then
                Data.Search = true
            end
            if Data.Notifications and type(Data.Notification) ~= "table" then
                Data.Notification = {
                    Title = "Changelog",
                    Content = "The changelog has been closed",
                    Duration = 3,
                }
            end
            return Library:Changelog(Data)
        end

        Library.MarkSearch = function(_, element, instance, label, extra)
            if not element or not instance then
                return
            end
            local parts = { tostring(label or "") }
            if type(extra) == "table" then
                for _, item in extra do
                    if type(item) == "string" then
                        TableInsert(parts, item)
                    elseif type(item) == "table" then
                        local name = item.Name or item.name or item.Text
                        if name then
                            TableInsert(parts, tostring(name))
                        end
                    end
                end
            end
            element._searchInst = instance
            element._searchIgnore = extra == false
            element._searchLabel = element._searchIgnore and "" or StringLower(TableConcat(parts, " "))
            local section = element.Section
            if type(section) == "table" then
                section._searchAll = section._searchAll or {}
                TableInsert(section._searchAll, element)
            end
        end

        Library.Window = function(self, Data)
            Data = Data or { }

            local Window = {
                Name = Data.Name or Data.name or "Window",
                SubName = Data.SubName or Data.subname or "Fine-tuning for sure wins",
                Logo = Data.Logo or Data.logo or "1l20959262762131",

                Pages = { },
                Items = { },
                SidebarRows = { },
                IsOpen = false,
                CurrentAlignment = "LeftTabs",
                TabSwitchCooldownSec = 0.5,
                _tabCooldownUntil = 0
            }

            local Items = { } do
                -- Same radius everywhere as MainFrame top-left (outer shell).
                local WINDOW_CORNER_RADIUS = 14
                local windowHost = Library.Holder.Instance
                if IsMobile then
                    windowHost = Instances:Create("Frame", {
                        Parent = windowHost,
                        Name = "WindowViewport",
                        Position = UDim2FromOffset(0, 0),
                        Size = UDim2New(1, 0, 1, 0),
                        BackgroundTransparency = 1,
                        Active = false,
                        BorderSizePixel = 0,
                    }).Instance
                end

                Items["MainFrame"] = Instances:Create("Frame", {
                    Parent = windowHost,
                    Name = "\0",
                    BorderColor3 = Library.Theme.Background,
                    AnchorPoint = Vector2New(0.5, 0.5),
                    BackgroundTransparency = 0.12,
                    Position = IsMobile and UDim2New(0.5, 0, 0.5, 0) or UDim2New(0.552, 0, 0.5, 0),
                    Size = Data.Size or (IsMobile and UDim2New(0, 520, 0, 420) or UDim2New(0, 940, 0, 860)),
                    Visible = not IsMobile,
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                    BackgroundColor3 = FromRGB(27, 25, 29)
                })  Items["MainFrame"]:AddToTheme({BackgroundColor3 = "Background", BorderColor3 = "Background"})

                Instances:Create("UICorner", {
                    Parent = Items["MainFrame"].Instance,
                    CornerRadius = UDimNew(0, WINDOW_CORNER_RADIUS)
                })

                if IsMobile then 
                    Items["MobileUIScale"] = Instances:Create("UIScale", {
                        Parent = Items["MainFrame"].Instance,
                        Name = "\0",
                        Scale = MathClamp(tonumber(Data.MobileScale) or 0.94, 0.5, 1)
                    })
                else
                    Items["IntroScale"] = Instance.new("UIScale")
                    Items["IntroScale"].Scale = 0.94
                    Items["IntroScale"].Parent = Items["MainFrame"].Instance
                end

                local main = Items["MainFrame"].Instance
                local moveMain, stopMainMotion = positionTween(main)
                Library.MainFrame = Items["MainFrame"]
                Library.MainWindow = Window
                if not IsMobile then
                    Library:MakeBlurred(Items["MainFrame"], Window)
                end

                if not IsMobile then
                    local corner = Instances:Create("TextButton", {
                        Parent = main,
                        Name = "ResizeCorner",
                        AutoButtonColor = false,
                        Text = "",
                        AnchorPoint = Vector2New(1, 1),
                        Position = UDim2New(1, -4, 1, -4),
                        Size = UDim2FromOffset(22, 22),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Visible = false,
                        ZIndex = 99999,
                    })
                    Items["ResizeCorner"] = corner

                    local icon = Instances:Create("ImageLabel", {
                        Parent = corner.Instance,
                        AnchorPoint = Vector2New(0.5, 0.5),
                        Position = UDim2New(0.5, 0, 0.5, 0),
                        Size = UDim2FromOffset(14, 14),
                        BackgroundTransparency = 1,
                        Interactable = false,
                        ZIndex = 100000,
                        ImageTransparency = 0.5,
                    })
                    icon:AddToTheme({ ImageColor3 = "Text" })
                    Library:SetIcon(icon.Instance, "move-diagonal-2")

                    local hoverTween = TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                    corner:OnHover(function() icon:Tween(hoverTween, { ImageTransparency = 0 }) end)
                    corner:OnHoverLeave(function() icon:Tween(hoverTween, { ImageTransparency = 0.5 }) end)

                    Window.CancelResize = Items["MainFrame"]:MakeResizeable(
                        Vector2New(640, 460), Vector2New(9999, 9999), Items["IntroScale"], corner, function()
                            if not Window.IsOpen then return false end
                            Window:CancelDrag()
                            return true
                        end
                    )
                end

                Items["LeftTabs"] = Instances:Create("Frame", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    Visible = true,
                    BorderColor3 = Library.Theme.Background,
                    AnchorPoint = Vector2New(0, 0),
                    Position = UDim2New(0, 0, 0, 55),
                    BackgroundTransparency = 0.12,
                    Size = UDim2New(0, 225, 1, -55),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                    BackgroundColor3 = FromRGB(27, 25, 29)
                })  Items["LeftTabs"]:AddToTheme({BackgroundColor3 = "Background", BorderColor3 = "Background"})

                Instances:Create("UICorner", {
                    Parent = Items["LeftTabs"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, WINDOW_CORNER_RADIUS),
                })

                Items["LeftTabsScroll"] = Instances:Create("ScrollingFrame", {
                    Parent = Items["LeftTabs"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(1, -2, 1, -2),
                    Position = UDim2New(0, 1, 0, 1),
                    AnchorPoint = Vector2New(0, 0),
                    CanvasSize = UDim2New(0, 0, 0, 0),
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    ScrollBarThickness = 5,
                    ScrollBarImageColor3 = Library.Theme.Accent,
                    ScrollingEnabled = true,
                    Active = true,
                    ClipsDescendants = true,
                    ZIndex = 2,
                })  Items["LeftTabsScroll"]:AddToTheme({ScrollBarImageColor3 = "Accent"})

                local drag, mobileOffset = nil, Vector2.zero
                local function cancelWindowDrag()
                    drag = nil
                    stopMainMotion()
                end
                Window.CancelDrag = cancelWindowDrag
                local header = Instances:Create("Frame", {
                    Parent = main,
                    Name = "WindowDragHandle",
                    Position = UDim2FromOffset(54, 0),
                    Size = UDim2New(1, IsMobile and -166 or -140, 0, 55),
                    BackgroundTransparency = 1,
                    Active = true,
                    ZIndex = 3,
                })
                local function startDrag(input)
                    local touch = input.UserInputType == Enum.UserInputType.Touch
                    if drag or not Window.IsOpen or (not touch and input.UserInputType ~= Enum.UserInputType.MouseButton1) then return end
                    stopMainMotion()
                    drag = {
                        input = input,
                        touch = touch,
                        start = input.Position,
                        position = main.Position,
                    }
                end
                header:Connect("InputBegan", startDrag)
                if not IsMobile then
                    Items["MainFrame"]:Connect("InputBegan", function(input)
                        if drag or input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
                        if not uiParent or UserInputService:GetFocusedTextBox() then return end
                        local ok, hits = pcall(function()
                            return uiParent:GetGuiObjectsAtPosition(input.Position.X, input.Position.Y)
                        end)
                        if not ok then return end
                        for _, hit in ipairs(hits) do
                            if hit == header.Instance then break end
                            if hit:IsDescendantOf(main) then
                                if hit:IsA("ScrollingFrame") then
                                    local right = hit.AbsolutePosition.X + hit.AbsoluteSize.X
                                    if hit.AbsoluteCanvasSize.Y > hit.AbsoluteWindowSize.Y and input.Position.X >= right - hit.ScrollBarThickness - 2 then
                                        return
                                    end
                                elseif hit:IsA("GuiButton") or hit:IsA("TextBox") or hit.Active then
                                    return
                                end
                            end
                        end
                        startDrag(input)
                    end)
                end
                Library:Connect(UserInputService.InputChanged, function(input)
                    if not drag or not Window.IsOpen then return end
                    if drag.touch and input ~= drag.input then return end
                    if not drag.touch and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
                    local movement = input.Position - drag.start
                    if not drag.moved and movement.Magnitude < (drag.touch and 8 or 4) then return end
                    drag.moved = true
                    local base = drag.position
                    local x, y = base.X.Offset + movement.X, base.Y.Offset + movement.Y
                    moveMain(UDim2New(base.X.Scale, x, base.Y.Scale, y))
                    if IsMobile then mobileOffset = Vector2New(x, y) end
                end)
                Library:Connect(UserInputService.InputEnded, function(input)
                    if drag and (input == drag.input
                        or (not drag.touch and input.UserInputType == Enum.UserInputType.MouseButton1)) then
                        drag = nil
                    end
                end)
                Library:Connect(UserInputService.WindowFocusReleased, function()
                    if IsMobile then mobileOffset = Vector2New(main.Position.X.Offset, main.Position.Y.Offset) end
                    cancelWindowDrag()
                end)

                function Window:IsWindowOffscreen()
                    local position = main.AbsolutePosition - windowHost.AbsolutePosition
                    local size = main.AbsoluteSize
                    local bounds = windowHost.AbsoluteSize
                    return position.X + size.X <= 0 or position.Y + size.Y <= 0
                        or position.X >= bounds.X or position.Y >= bounds.Y
                end

                do
                    Items["FloatingButton"] = Instances:Create("TextButton", {
                        Parent = Library.Holder.Instance,
                        Text = "",
                        AutoButtonColor = false,
                        Name = "\0",
                        Position = IsMobile and UDim2New(1, -36, 0.22, 0) or UDim2New(0.5, 0, 0, 20),
                        AnchorPoint = Vector2New(0.5, 0),
                        Visible = true,
                        BorderColor3 = FromRGB(0, 0, 0),
                        Size = UDim2New(0, 54, 0, 54),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 0.14,
                        ZIndex = 127,
                        BackgroundColor3 = Library.Theme.Background
                    })  Items["FloatingButton"]:AddToTheme({BackgroundColor3 = "Background"})

                    Instances:Create("UIStroke", {
                        Parent = Items["FloatingButton"].Instance,
                        Name = "\0",
                        Thickness = 1.25,
                        Transparency = 0.28,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Color = FromRGB(90, 165, 255)
                    }):AddToTheme({Color = "Accent"})

                    Items["FloatingLogo"] = Instances:Create("ImageLabel", {
                        Parent = Items["FloatingButton"].Instance,
                        BorderColor3 = FromRGB(0, 0, 0),
                        Name = "\0",
                        Image = "rbxassetid://" .. Window.Logo,
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2New(0.5, 0.5),
                        Position = UDim2New(0.5, 0, 0.5, 0),
                        ZIndex = 128,
                        Size = UDim2New(1, -22, 1, -22),
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })
        
                    Instances:Create("UICorner", {
                        Parent = Items["FloatingButton"].Instance,
                        CornerRadius = UDimNew(1, 0)
                    }) 

                    local FloatGrad = Instances:Create("UIGradient", {
                        Parent = Items["FloatingLogo"].Instance,
                        Name = "\0",
                        Enabled = false,
                        Rotation = -115,
                        Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                    })
                    FloatGrad:AddToTheme({Color = function()
                        return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                    end})

                    Library.FloatingButtonWidget = Items["FloatingButton"]

                    local button = Items["FloatingButton"].Instance
                    local holder = Library.Holder.Instance
                    local moveButton, stopButtonMotion = positionTween(button)
                    local press
                    local restingPosition

                    local function keepOnScreen(position)
                        local bounds, size = holder.AbsoluteSize, button.AbsoluteSize
                        local padding = 8
                        local halfWidth = size.X * 0.5
                        return Vector2New(
                            MathClamp(position.X, halfWidth + padding, math.max(halfWidth + padding, bounds.X - halfWidth - padding)),
                            MathClamp(position.Y, padding, math.max(padding, bounds.Y - size.Y - padding))
                        )
                    end

                    local function applyDrag(input)
                        local delta = Vector2New(input.Position.X, input.Position.Y) - press.pointer
                        if delta.Magnitude >= (press.touch and 10 or 5) then press.moved = true end
                        if not press.moved then return end
                        local position = keepOnScreen(press.origin + delta)
                        local bounds = holder.AbsoluteSize
                        if bounds.X <= 0 or bounds.Y <= 0 then return end
                        restingPosition = Vector2New(position.X / bounds.X, position.Y / bounds.Y)
                        moveButton(UDim2FromOffset(position.X, position.Y))
                    end

                    Items["FloatingButton"]:Connect("InputBegan", function(input)
                        local touch = input.UserInputType == Enum.UserInputType.Touch
                        if (press and not press.finished)
                            or (not touch and input.UserInputType ~= Enum.UserInputType.MouseButton1) then return end
                        stopButtonMotion()
                        local position = button.AbsolutePosition - holder.AbsolutePosition
                        press = {
                            input = input,
                            touch = touch,
                            pointer = Vector2New(input.Position.X, input.Position.Y),
                            origin = position + Vector2New(button.AbsoluteSize.X * 0.5, 0),
                        }
                    end)
                    Library:Connect(UserInputService.InputChanged, function(input)
                        if press and not press.finished and ((press.touch and input == press.input)
                            or (not press.touch and input.UserInputType == Enum.UserInputType.MouseMovement)) then
                            applyDrag(input)
                        end
                    end)
                    Library:Connect(UserInputService.InputEnded, function(input)
                        if not press or press.finished or (input ~= press.input
                            and (press.touch or input.UserInputType ~= Enum.UserInputType.MouseButton1)) then return end
                        press.cancelled = input.UserInputState == Enum.UserInputState.Cancel
                        if press.touch and not press.cancelled then applyDrag(input) end
                        press.finished = true
                    end)
                    Items["FloatingButton"]:Connect("Activated", function(input)
                        if not button.Visible then return end
                        if press and input then
                            local inputType = input.UserInputType
                            if inputType == Enum.UserInputType.Touch then
                                if input ~= press.input then return end
                                if not press.finished then applyDrag(input) end
                            end
                            if (inputType == Enum.UserInputType.Touch or inputType == Enum.UserInputType.MouseButton1)
                                and (press.moved or press.cancelled or input.UserInputState == Enum.UserInputState.Cancel) then return end
                        end
                        Window:Toggle()
                    end)
                    local function cancelDrag()
                        if press and not press.finished then
                            press.finished, press.cancelled = true, true
                        end
                        stopButtonMotion()
                    end
                    Library:Connect(UserInputService.WindowFocusReleased, cancelDrag)
                    local function repositionFloatingButton()
                        cancelDrag()
                        local bounds = holder.AbsoluteSize
                        if bounds.X <= 0 or bounds.Y <= 0 then return end
                        local target
                        if restingPosition then
                            target = Vector2New(bounds.X * restingPosition.X, bounds.Y * restingPosition.Y)
                        elseif IsMobile then
                            target = Vector2New(bounds.X - 36, math.max(68, bounds.Y * 0.22))
                        else
                            return
                        end
                        local position = keepOnScreen(target)
                        button.Position = UDim2FromOffset(position.X, position.Y)
                    end
                    Library:Connect(holder:GetPropertyChangedSignal("AbsoluteSize"), repositionFloatingButton)
                    repositionFloatingButton()
                end


                Items["PagePlaceholder"] = Instances:Create("Frame", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    Visible = true,
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 0),
                    BackgroundTransparency = 1,
                    Size = UDim2New(0, 0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UIListLayout", {
                    Parent = Items["LeftTabsScroll"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 12),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Instances:Create("UIPadding", {
                    Parent = Items["LeftTabsScroll"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 8),
                    PaddingBottom = UDimNew(0, 12),
                    PaddingRight = UDimNew(0, 12),
                    PaddingLeft = UDimNew(0, 12)
                })

                Items["LeftTabsScroll"].Instance.Position = UDim2New(0, 0, 0, 50)
                Items["LeftTabsScroll"].Instance.Size = UDim2New(1, 0, 1, -54)

                Items["TabSearch"] = Instances:Create("Frame", {
                    Parent = Items["LeftTabs"].Instance,
                    Name = "\0",
                    BackgroundColor3 = FromRGB(27, 26, 29),
                    BackgroundTransparency = 0.08,
                    BorderSizePixel = 0,
                    Position = UDim2New(0, 12, 0, 10),
                    Size = UDim2New(1, -24, 0, 34),
                    ZIndex = 6,
                    Active = true,
                })
                Items["TabSearch"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["TabSearch"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 8),
                })

                local searchStroke = Instances:Create("UIStroke", {
                    Parent = Items["TabSearch"].Instance,
                    Name = "\0",
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Thickness = 1,
                    Transparency = 0.55,
                    Color = FromRGB(38, 36, 46),
                })
                searchStroke:AddToTheme({Color = "Outline"})

                local searchIcon = Instances:Create("ImageLabel", {
                    Parent = Items["TabSearch"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2New(0, 0.5),
                    Position = UDim2New(0, 10, 0.5, 0),
                    Size = UDim2New(0, 14, 0, 14),
                    ImageColor3 = FromRGB(255, 255, 255),
                    ZIndex = 7,
                    Active = false,
                })
                Library:SetIcon(searchIcon.Instance, "search")
                Instances:Create("UIGradient", {
                    Parent = searchIcon.Instance,
                    Name = "\0",
                    Rotation = -115,
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                local searchBox = Instances:Create("TextBox", {
                    Parent = Items["TabSearch"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Position = UDim2New(0, 30, 0, 0),
                    Size = UDim2New(1, -58, 1, 0),
                    FontFace = Library.Fonts.Light,
                    PlaceholderText = "Search",
                    PlaceholderColor3 = FromRGB(120, 118, 130),
                    Text = "",
                    TextColor3 = FromRGB(240, 240, 240),
                    TextSize = 13,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ClearTextOnFocus = false,
                    ZIndex = 7,
                })
                searchBox:AddToTheme({TextColor3 = "Text"})

                local searchClear = Instances:Create("TextButton", {
                    Parent = Items["TabSearch"].Instance,
                    Name = "\0",
                    AutoButtonColor = false,
                    Text = "",
                    Visible = false,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2New(1, 0.5),
                    Position = UDim2New(1, -4, 0.5, 0),
                    Size = UDim2New(0, 22, 0, 22),
                    ZIndex = 8,
                })
                local clearIcon = Instances:Create("ImageLabel", {
                    Parent = searchClear.Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    Size = UDim2New(0, 12, 0, 12),
                    ImageColor3 = FromRGB(180, 178, 190),
                    ZIndex = 9,
                    Active = false,
                })
                Library:SetIcon(clearIcon.Instance, "x")

                Items["TabSearchEmpty"] = Instances:Create("TextLabel", {
                    Parent = Items["LeftTabsScroll"].Instance,
                    Name = "\0",
                    Visible = false,
                    LayoutOrder = -1000,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(1, 0, 0, 28),
                    FontFace = Library.Fonts.Light,
                    Text = "Nothing found",
                    TextColor3 = FromRGB(120, 118, 140),
                    TextSize = 13,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ZIndex = 3,
                })

                local function paintSearch(focused)
                    TweenService:Create(searchStroke.Instance, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                        Transparency = focused and 0.15 or 0.55,
                        Color = focused and Library.Theme.Accent or Library.Theme.Outline,
                    }):Play()
                end

                local function setSidebarRow(row, on)
                    local inst = row.Instance
                    if not inst or row.Shown == on then
                        return
                    end
                    row.Shown = on
                    local info = TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                    local goal = UDim2New(row.XScale, row.XOffset, 0, on and row.RestY or 0)
                    if on then
                        inst.Visible = true
                    end
                    local tween = TweenService:Create(inst, info, { Size = goal })
                    tween:Play()
                    if not on then
                        tween.Completed:Connect(function()
                            if row.Shown == false and inst.Parent then
                                inst.Visible = false
                            end
                        end)
                    end
                end

                local searchPrev = {}

                local function restoreSearched(inst)
                    if not inst then
                        return
                    end
                    local prev = searchPrev[inst]
                    if prev ~= nil then
                        inst.Visible = prev
                        searchPrev[inst] = nil
                    end
                end

                local function hideSearched(inst)
                    if not inst then
                        return
                    end
                    if searchPrev[inst] == nil then
                        searchPrev[inst] = inst.Visible
                    end
                    inst.Visible = false
                end

                function Window:TrackSidebar(inst, kind, label, page)
                    if not inst then
                        return
                    end
                    inst.ClipsDescendants = true
                    local sz = inst.Size
                    TableInsert(self.SidebarRows, {
                        Instance = inst,
                        Kind = kind,
                        Label = StringLower(tostring(label or "")),
                        Page = page,
                        RestY = sz.Y.Offset,
                        XScale = sz.X.Scale,
                        XOffset = sz.X.Offset,
                        Shown = true,
                    })
                end

                function Window:FilterSidebar(query)
                    query = StringLower(tostring(query or ""))
                    local rows = self.SidebarRows

                    local function sectionFrame(section)
                        local items = section and section.Items
                        local frame = items and items.Section
                        return frame and frame.Instance
                    end

                    local function restorePage(page)
                        if not page then
                            return
                        end
                        if page.Sections then
                            for _, section in page.Sections do
                                restoreSearched(sectionFrame(section))
                                for _, element in section._searchAll or section.Elements or {} do
                                    restoreSearched(element._searchInst)
                                    local nested = element.Settings
                                    if type(nested) == "table" then
                                        for _, sub in nested._searchAll or nested.Elements or {} do
                                            restoreSearched(sub._searchInst)
                                        end
                                    end
                                end
                            end
                        end
                        if page._searchCards then
                            for _, card in page._searchCards do
                                restoreSearched(card.Instance)
                            end
                        end
                    end

                    for _, page in self.Pages or {} do
                        restorePage(page)
                    end

                    if query == "" then
                        for _, row in rows do
                            setSidebarRow(row, true)
                        end
                        Items["TabSearchEmpty"].Instance.Visible = false
                        return
                    end

                    local pageFull = {}
                    local pageShow = {}
                    local keep = {}

                    for _, row in rows do
                        if row.Kind == "page" and row.Page and StringFind(row.Label, query, 1, true) then
                            pageFull[row.Page] = true
                            pageShow[row.Page] = true
                        end
                    end

                    local function note(page, section, element, parent)
                        if not page or not element or element._searchIgnore then
                            return
                        end
                        local label = element._searchLabel or ""
                        local hit = pageFull[page] or (label ~= "" and StringFind(label, query, 1, true))
                        if not hit then
                            return
                        end
                        pageShow[page] = true
                        if element._searchInst then
                            keep[element._searchInst] = true
                        end
                        if parent and parent._searchInst and not parent._searchIgnore then
                            keep[parent._searchInst] = true
                        end
                    end

                    for _, page in self.Pages or {} do
                        if page.Sections then
                            for _, section in page.Sections do
                                for _, element in section._searchAll or section.Elements or {} do
                                    note(page, section, element, nil)
                                    local nested = element.Settings
                                    if type(nested) == "table" then
                                        for _, sub in nested._searchAll or nested.Elements or {} do
                                            note(page, section, sub, element)
                                        end
                                    end
                                end
                            end
                        end
                        if page._searchCards then
                            for _, card in page._searchCards do
                                if card.Label ~= "" and StringFind(card.Label, query, 1, true) then
                                    pageShow[page] = true
                                end
                            end
                        end
                    end

                    for _, page in self.Pages or {} do
                        if pageFull[page] or not pageShow[page] or not page.Sections then
                            continue
                        end
                        for _, section in page.Sections do
                            local any = false
                            for _, element in section._searchAll or section.Elements or {} do
                                local inst = element._searchInst
                                local show = inst and keep[inst]
                                if inst then
                                    if show then
                                        any = true
                                    else
                                        hideSearched(inst)
                                    end
                                end
                                local nested = element.Settings
                                if type(nested) == "table" then
                                    for _, sub in nested._searchAll or nested.Elements or {} do
                                        if sub._searchInst and not keep[sub._searchInst] then
                                            hideSearched(sub._searchInst)
                                        end
                                    end
                                end
                            end
                            if not any then
                                hideSearched(sectionFrame(section))
                            end
                        end
                        if page.ColumnsData then
                            for _, column in page.ColumnsData do
                                if column.Instance then
                                    column.Instance.CanvasPosition = Vector2New(0, 0)
                                end
                            end
                        end
                    end

                    local visible = {}
                    for index, row in rows do
                        if row.Kind == "page" and row.Page and pageShow[row.Page] then
                            visible[index] = true
                        end
                    end

                    for index, row in rows do
                        if row.Kind == "page" and visible[index] then
                            for back = index - 1, 1, -1 do
                                local kind = rows[back].Kind
                                if kind == "category" then
                                    visible[back] = true
                                    break
                                elseif kind == "divider" then
                                    visible[back] = true
                                end
                            end
                        end
                    end

                    local any = false
                    for index, row in rows do
                        local show = visible[index] == true
                        if show then
                            any = true
                        end
                        setSidebarRow(row, show)
                    end
                    Items["TabSearchEmpty"].Instance.Visible = not any
                    Items["LeftTabsScroll"].Instance.CanvasPosition = Vector2New(0, 0)
                end

                searchBox:Connect("Focused", function()
                    paintSearch(true)
                end)
                searchBox:Connect("FocusLost", function()
                    paintSearch(false)
                end)
                Library:Connect(searchBox.Instance:GetPropertyChangedSignal("Text"), function()
                    local text = searchBox.Instance.Text or ""
                    searchClear.Instance.Visible = text ~= ""
                    Window:FilterSidebar(text)
                end)
                searchClear:Connect("Activated", function()
                    searchBox.Instance.Text = ""
                    pcall(function()
                        searchBox.Instance:CaptureFocus()
                    end)
                end)

                Items["Logo"] = Instances:Create("ImageLabel", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 255, 255),
                    ScaleType = Enum.ScaleType.Fit,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 35, 0, 35),
                    Image = "rbxassetid://"..Window.Logo,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 12, 0, 12),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["Title"] = Instances:Create("TextLabel", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Window.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 52, 0, 13),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Title"]:AddToTheme({TextColor3 = "Text"})
                
                local snowflake = Instances:Create("Frame", {
                    Parent = main,
                    Name = "WinterTitleIcon",
                    AnchorPoint = Vector2New(0, 0.5),
                    Size = UDim2FromOffset(16, 16),
                    BackgroundTransparency = 1,
                    Interactable = false,
                    Visible = false,
                    ZIndex = 2,
                }).Instance
                winterSnowflake(snowflake)
                function Window:UpdateWinterTitle()
                    local title = Items["Title"].Instance
                    local enabled = Library._winter.on
                    local x, y = IsMobile and 59 or 52, IsMobile and 10 or 13
                    snowflake.Position = UDim2FromOffset(x, y + (IsMobile and 9 or 7.5))
                    snowflake.Visible = enabled
                    title.Position = UDim2FromOffset(x + (enabled and 21 or 0), y)
                    if IsMobile then title.Size = UDim2New(1, enabled and -189 or -168, 0, 18) end
                end

                Items["SubTitle"] = Instances:Create("TextLabel", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.4000000059604645,
                    Text = Window.SubName,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 52, 0, 30),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["SubTitle"]:AddToTheme({TextColor3 = "Text"})

                Items["Content"] = Instances:Create("Frame", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    BorderColor3 = Library.Theme.Background,
                    BackgroundTransparency = 0.75,
                    Position = UDim2New(0, 225, 0, 55),
                    Size = UDim2New(1, -225, 1, -55),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                    BackgroundColor3 = FromRGB(27, 25, 29)
                })  Items["Content"]:AddToTheme({BackgroundColor3 = "Background", BorderColor3 = "Background"})

                Instances:Create("UICorner", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, WINDOW_CORNER_RADIUS)
                })

                Items["CloseButton"] = Instances:Create("TextButton", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(1, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.20000000298023224,
                    Position = UDim2New(1, -14, 0, 11),
                    Size = UDim2New(0, 32, 0, 32),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(27, 25, 29)
                })  Items["CloseButton"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["CloseButton"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })
                
                Items["CloseIcon"] = Instances:Create("ImageLabel", {
                    Parent = Items["CloseButton"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(240, 240, 240),
                    ImageTransparency = 0.30000001192092896,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 11, 0, 11),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Image = "rbxassetid://130510492706892",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    ZIndex = 3,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["CloseIcon"]:AddToTheme({ImageColor3 = "Text"})        
                
                Items["CloseButton"]:Connect("Activated", function()
                    Library:Unload()
                end)

                Items["CloseIconAccent"] = Instances:Create("Frame", {
                    Parent = Items["CloseButton"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    BorderSizePixel = 0,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    Size = UDim2New(0, 0, 0, 0),
                    ZIndex = 2,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UICorner", {
                    Parent = Items["CloseIconAccent"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })

                function Window:SetTransparency()
                    Items["MainFrame"].Instance.BackgroundTransparency = Library.Flags["BackgroundTransparency"] 
                    Items["LeftTabs"].Instance.BackgroundTransparency = Library.Flags["BackgroundTransparency"]  
                    Window:UpdateFloatingButton()
                    Items["FloatingButton"].Instance.BackgroundTransparency = Library.Flags["BackgroundTransparency"]
                end

                Instances:Create("UIGradient", {
                    Parent = Items["CloseIconAccent"].Instance,
                    Name = "\0",
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))},
                    Rotation = -115
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                Items["MinimizeButton"] = Instances:Create("TextButton", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(1, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.20000000298023224,
                    Position = UDim2New(1, -56, 0, 11),
                    Size = UDim2New(0, 32, 0, 32),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(27, 25, 29)
                })  Items["MinimizeButton"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["MinimizeButton"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })

                Items["MinimizeIcon"] = Instances:Create("ImageLabel", {
                    Parent = Items["MinimizeButton"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(240, 240, 240),
                    ImageTransparency = 0.30000001192092896,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 14, 0, 14),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Image = "",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    ZIndex = 3,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["MinimizeIcon"]:AddToTheme({ImageColor3 = "Text"})
                Library:SetIcon(Items["MinimizeIcon"].Instance, "minus")

                Items["MinimizeIconAccent"] = Instances:Create("Frame", {
                    Parent = Items["MinimizeButton"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    BorderSizePixel = 0,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    Size = UDim2New(0, 0, 0, 0),
                    ZIndex = 2,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UICorner", {
                    Parent = Items["MinimizeIconAccent"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["MinimizeIconAccent"].Instance,
                    Name = "\0",
                    Rotation = -115
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                Items["MinimizeButton"]:Connect("Activated", function()
                    Window:SetOpen(false)
                end)

                Items["MinimizeButton"]:OnHover(function()
                    Items["MinimizeIconAccent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Size = UDim2New(1, 0, 1, 0),
                        BackgroundTransparency = 0
                    })
                end)

                Items["MinimizeButton"]:OnHoverLeave(function()
                    Items["MinimizeIconAccent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Size = UDim2New(0, 0, 0, 0),
                        BackgroundTransparency = 1
                    })
                end)

                Items["CloseButton"]:OnHover(function()
                    Items["CloseIconAccent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Size = UDim2New(1, 0, 1, 0),
                        BackgroundTransparency = 0
                    })
                end)

                Items["CloseButton"]:OnHoverLeave(function()
                    Items["CloseIconAccent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Size = UDim2New(0, 0, 0, 0),
                        BackgroundTransparency = 1
                    })
                end)
                
                if IsMobile then
                    local sidebar = Items["LeftTabs"].Instance
                    local content = Items["Content"].Instance
                    local narrow, navigationOpen = false, false
                    local navigation = Instances:Create("TextButton", {
                        Parent = main,
                        Text = "",
                        Position = UDim2FromOffset(8, 6),
                        Size = UDim2FromOffset(44, 44),
                        AutoButtonColor = true,
                        Visible = false,
                        ZIndex = 5,
                    })
                    navigation:AddToTheme({ BackgroundColor3 = "Element" })
                    Instances:Create("UICorner", { Parent = navigation.Instance, CornerRadius = UDimNew(0, 9) })
                    local navIcon = Instances:Create("ImageLabel", {
                        Parent = navigation.Instance,
                        Position = UDim2FromOffset(12, 12),
                        Size = UDim2FromOffset(20, 20),
                        BackgroundTransparency = 1,
                        ZIndex = 6,
                    })
                    navIcon:AddToTheme({ ImageColor3 = "Accent" })
                    local navText = Instances:Create("TextLabel", {
                        Parent = navigation.Instance,
                        Size = UDim2New(1, 0, 1, 0),
                        TextSize = 22,
                        BackgroundTransparency = 1,
                        ZIndex = 6,
                    })
                    navText:AddToTheme({ TextColor3 = "Accent" })

                    for name, symbol in { Close = "×", Minimize = "−" } do
                        local button = Items[name .. "Button"]
                        button.Instance.Text = symbol
                        button.Instance.TextSize = 24
                        button:AddToTheme({ TextColor3 = "Text", BackgroundColor3 = "Element" })
                        Items[name .. "Icon"].Instance.Visible = false
                    end

                    function Window:SetNavigationOpen(open)
                        navigationOpen = narrow and open
                        sidebar.Visible = not narrow or navigationOpen
                        content.Visible = not navigationOpen
                        local icon = navigationOpen and "arrow-left" or "menu"
                        local url = Library:ResolveIcon(icon)
                        if url then Library:SetIcon(navIcon.Instance, icon) end
                        navIcon.Instance.Visible = url ~= nil
                        navText.Instance.Visible = not url
                        navText.Instance.Text = navigationOpen and "‹" or "☰"
                    end
                    navigation:Connect("Activated", function() Window:SetNavigationOpen(not navigationOpen) end)

                    local mobileScale = Items["MobileUIScale"].Instance
                    local baseScale, dpiFactor = mobileScale.Scale, 1
                    function Window:FitMobileWindow(recenter)
                        cancelWindowDrag()
                        if recenter then mobileOffset = Vector2.zero end
                        local bounds = windowHost.AbsoluteSize
                        if bounds.X <= 0 or bounds.Y <= 0 then
                            main.Visible = false
                            return
                        end
                        local preferred = Data.Size
                        local width = MathClamp(bounds.X - 24, 1, 780)
                        local height = MathClamp(bounds.Y - 24, 1, 550)
                        if preferred then
                            local preferredWidth = bounds.X * preferred.X.Scale + preferred.X.Offset * baseScale
                            local preferredHeight = bounds.Y * preferred.Y.Scale + preferred.Y.Offset * baseScale
                            if preferredWidth > 0 then width = math.min(width, preferredWidth) end
                            if preferredHeight > 0 then height = math.min(height, preferredHeight) end
                        end
                        local scale = math.min(baseScale * dpiFactor, width / 285)
                        mobileScale.Scale = scale
                        main.AnchorPoint = Vector2New(0.5, 0.5)
                        main.Position = UDim2New(0.5, mobileOffset.X, 0.5, mobileOffset.Y)
                        main.Size = UDim2FromOffset(math.floor(width / scale), math.floor(height / scale))

                        local wasNarrow = narrow
                        narrow = width < 620
                        local sidebarWidth = 208
                        navigation.Instance.Visible = narrow
                        Items["Logo"].Instance.Visible = not narrow
                        sidebar.Size = UDim2New(narrow and 1 or 0, narrow and 0 or sidebarWidth, 1, -55)
                        content.Position = UDim2FromOffset(narrow and 0 or sidebarWidth, 55)
                        content.Size = UDim2New(1, narrow and 0 or -sidebarWidth, 1, -55)
                        for _, name in { "CloseButton", "MinimizeButton" } do
                            Items[name].Instance.Size = UDim2FromOffset(44, 44)
                        end
                        Items["CloseButton"].Instance.Position = UDim2New(1, -8, 0, 6)
                        Items["MinimizeButton"].Instance.Position = UDim2New(1, -58, 0, 6)
                        for _, name in { "Title", "SubTitle" } do
                            local label = Items[name].Instance
                            label.AutomaticSize = Enum.AutomaticSize.None
                            label.Size = UDim2New(1, -168, 0, 18)
                            label.Position = UDim2FromOffset(59, name == "Title" and 10 or 29)
                            label.TextTruncate = Enum.TextTruncate.AtEnd
                            label.TextXAlignment = Enum.TextXAlignment.Left
                        end
                        Window:UpdateWinterTitle()
                        Window:SetNavigationOpen(wasNarrow and navigationOpen)
                        main.Visible = Window.IsOpen
                    end
                    function Window:SetMobileDPIScale(factor)
                        dpiFactor = factor
                        self:FitMobileWindow()
                    end
                    Library:Connect(windowHost:GetPropertyChangedSignal("AbsoluteSize"), function() Window:FitMobileWindow() end)
                    Window:FitMobileWindow()
                end

                Window.Items = Items
                if Library._themeEffect == "Winter" or Library._winter.on then
                    Library:SetWinter(true)
                end
            end
            
            local Debounce = false

            function Window:UpdateFloatingButton()
                Items["FloatingButton"].Instance.Visible = Library.Flags["FloatingButtonVisible"] ~= false
                    or (IsMobile and not Window.IsOpen)
            end

            function Window:SetCenter()
                if IsMobile then
                    Window:FitMobileWindow(true)
                    return
                end
                task.wait()
                local frame = Items["MainFrame"].Instance
                local offset = frame.AbsolutePosition - frame.Parent.AbsolutePosition
                frame.AnchorPoint = Vector2.zero
                frame.Position = UDim2FromOffset(offset.X, offset.Y)
            end

            function Window:SetOpen(Bool)
                if not Bool then Window:CancelDrag() end
                if not Bool and (IsMobile or not Debounce) then
                    local tour = Library._whatsNew
                    if tour and tour.Window == Window then tour.Destroy() end
                end
                if IsMobile then
                    Window.IsOpen = Bool
                    if Bool then
                        Window:FitMobileWindow(Window:IsWindowOffscreen())
                    else
                        Items["MainFrame"].Instance.Visible = false
                        Window:SetNavigationOpen(false)
                    end
                    Window:UpdateFloatingButton()
                    if not Bool then
                        for frame in Library.OpenFrames do
                            if frame.Window == Window then frame:SetOpen(false) end
                        end
                    end
                    return
                end
                if Debounce then 
                    return
                end

                Window.IsOpen = Bool
                if Items["ResizeCorner"] then Items["ResizeCorner"].Instance.Visible = Bool end
                if not Bool and Window.CancelResize then Window.CancelResize() end

                Debounce = true 

                if Window.IsOpen then
                    if Window:IsWindowOffscreen() then
                        local frame = Items["MainFrame"].Instance
                        frame.AnchorPoint = Vector2New(0.5, 0.5)
                        frame.Position = UDim2New(0.5, 0, 0.5, 0)
                    end
                    Items["MainFrame"].Instance.Visible = true 
                elseif Window.SetNavigationOpen then
                    Window:SetNavigationOpen(false)
                end

                local Descendants = Items["MainFrame"].Instance:GetDescendants()
                TableInsert(Descendants, Items["MainFrame"].Instance)
                local winterLayer = Library._winter.layer

                local NewTween

                for Index, Value in Descendants do 
                    if winterLayer and (Value == winterLayer or Value:IsDescendantOf(winterLayer)) then continue end
                    local TransparencyProperty = Tween:GetProperty(Value)

                    if not TransparencyProperty then
                        continue 
                    end

                    if type(TransparencyProperty) == "table" then 
                        for _, Property in TransparencyProperty do 
                            NewTween = Tween:FadeItem(Value, Property, Bool, Library.FadeSpeed)
                        end
                    else
                        NewTween = Tween:FadeItem(Value, TransparencyProperty, Bool, Library.FadeSpeed)
                    end
                end
                
                local function finish()
                    Debounce = false 
                    Items["MainFrame"].Instance.Visible = Window.IsOpen
                end
                if NewTween and NewTween.Tween then NewTween.Tween.Completed:Once(finish) else finish() end
            end

            function Window:Toggle()
                Window:SetOpen(not Window.IsOpen)
            end

            function Window:ShowPage(page)
                if page.Window ~= self then return false end
                if not page.Active then
                    local now = tick()
                    if not IsMobile and now < self._tabCooldownUntil then return false end
                    page:Turn(true)
                    if not page.Active then return false end
                    for _, other in self.Pages do
                        if other ~= page and other.InstantDeactivate then other:InstantDeactivate() end
                    end
                    self._tabCooldownUntil = now + self.TabSwitchCooldownSec
                end
                if self.SetNavigationOpen then self:SetNavigationOpen(false) end
                return true
            end

            function Window:Init()
                task.spawn(function()
                    if Items["IntroScale"] then
                        TweenService:Create(Items["IntroScale"], TweenInfo.new(0.48, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Scale = 1}):Play()
                    end
                    local firstPage = Window.Pages and Window.Pages[1]
                    if firstPage and not firstPage.Active then
                        firstPage:Turn(true)
                    end
                    for __, Value in Window.Pages do 
                        if Value.Active then 
                            for _, Value2 in Value.Sections do 
                                task.spawn(function()
                                    Value2:TweenElements(true)
                                end)
                            end
                        end
                    end
                end)
            end

            --[[
            function Window:GetClosestFrame(Position, Instances)
                local ClosestRadius = math.huge
                local ClosestFrame

                local String = {"Items.LeftTabs", "Items.RightTabs", "Items.BottomTabs", "Items.TopTabs"}

                for Index, Value in (Instances or {Items.LeftTabs.Instance, Items.RightTabs.Instance, Items.BottomTabs.Instance, Items.TopTabs.Instance}) do
                    local Magnitude = (Vector2New(Value.AbsolutePosition.X, Value.AbsolutePosition.Y) - Position).Magnitude
                    if Magnitude < ClosestRadius then
                        ClosestFrame = String[Index]:gsub("Items.", "")
                        ClosestRadius = Magnitude
                    end
                end 

                return ClosestFrame
            end 

            function Window:UpdateTabs(CurrentAlignment)
                if CurrentAlignment == "TopTabs" or CurrentAlignment == "BottomTabs" then
                    for Index, Value in Window.Pages do 
                        Value.Items.Inactive.Instance.Parent = Items[CurrentAlignment].Instance
                        Value.Items.Inactive.Instance.Size = UDim2New(0, 70, 0, 60)
                        Value.Items.Text.Instance.Position = UDim2New(0.5, 0, 1, -2)
                        Value.Items.Text.Instance.AnchorPoint = Vector2New(0.5, 1)
                        Value.Items.Icon.Instance.AnchorPoint = Vector2New(0.5, 0.5)
                        Value.Items.Gradient.Instance.Rotation = -90
                        
                        if Value.Active then 
                            Value.Items.Icon.Instance.Size = UDim2New(0, 32, 0, 32)
                            Value.Items.Icon.Instance.Position = UDim2New(0.5, 0, 0.5, 0)
                            Value.Items.Text.Instance.TextTransparency = 1
                        else
                            Value.Items.Icon.Instance.Size = UDim2New(0, 24, 0, 24)
                            Value.Items.Icon.Instance.Position = UDim2New(0.5, 0, 0.5, -8)
                            Value.Items.Text.Instance.TextTransparency = 0
                        end
                    end
                elseif CurrentAlignment == "LeftTabs" or CurrentAlignment == "RightTabs" then
                    for Index, Value in Window.Pages do
                        Value.Items.Inactive.Instance.Parent = Items[CurrentAlignment].Instance
                        Value.Items.Inactive.Instance.Size = UDim2New(0, 200, 0, 40)

                        Value.Items.Text.Instance.Position = UDim2New(45, 0, 0.5, 0)
                        Value.Items.Text.Instance.AnchorPoint = Vector2New(0, 0.5)

                        Value.Items.Icon.Instance.AnchorPoint = Vector2New(0, 0.5)
                        Value.Items.Icon.Instance.Position = UDim2New(16, 0, 0.5, 0)
                        Value.Items.Icon.Instance.Size = UDim2New(0, 18, 0, 18)

                        Value.Items.Gradient.Instance.Rotation = 0
                    end
                        
                end
            end

            function Window:UpdateFrameSide(OldFrame, NewFrame)
                OldFrame.Instance.Visible = false 
                NewFrame.Instance.Visible = true
                Window:UpdateTabs(Window.CurrentAlignment)
            end

            function Window:UpdateHighlight(CurrentFrame, Bool)
                if Bool then
                    CurrentFrame.Instance.Visible = false 
                    Items["PagePlaceholder"].Instance.Visible = true
                else
                    CurrentFrame.Instance.Visible = true 
                    Items["PagePlaceholder"].Instance.Visible = false
                end
            end

            for Index, Value in {"Left", "Top", "Bottom", "Right"} do 
                local TabDragging = false
                local TabItem = Items[Value.."Tabs"]
                local SelectedParent

                TabItem:Connect("InputBegan", function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 then 
                        TabItem.Instance.Parent = Library.Holder.Instance
                        Window:UpdateHighlight(TabItem, true)
                        Items["PagePlaceholder"]:Tween(nil, {BackgroundTransparency = 0.3})
                        TabDragging = true 
                    end
                end)

                TabItem:Connect("InputEnded", function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                        TabDragging = false

                        if SelectedParent then
                            Items["PagePlaceholder"]:Tween(nil, {BackgroundTransparency = 1})
                            Window:UpdateHighlight(TabItem, false)
                            Window:UpdateFrameSide(TabItem, Items[SelectedParent])
                            Window.CurrentAlignment = SelectedParent
                        end
                    end                    
                end)

                Library:Connect(UserInputService.InputChanged, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseMovement and TabDragging then 
                        SelectedParent = Window:GetClosestFrame(Vector2New(Input.Position.X, Input.Position.Y - 36))
                        local TargetSize
                        local TargetPosition
                        local TargetAnchorPoint

                        if SelectedParent == "LeftTabs" then
                            TargetSize = UDim2New(0, 225, 1, 0)
                            TargetPosition = UDim2New(0, 0, 0, 0)
                            TargetAnchorPoint = Vector2New(1, 0)
                        elseif SelectedParent == "RightTabs" then
                            TargetSize = UDim2New(0, 225, 1, 0)
                            TargetPosition = UDim2New(1, 0, 0, 0)
                            TargetAnchorPoint = Vector2New(0, 0)
                        elseif SelectedParent == "TopTabs" then
                            TargetSize = UDim2New(1, 0, 0, 80)
                            TargetPosition = UDim2New(0, 0, 0, 0)
                            TargetAnchorPoint = Vector2New(0, 1)
                        elseif SelectedParent == "BottomTabs" then
                            TargetSize = UDim2New(1, 0, 0, 90)
                            TargetPosition = UDim2New(0, 0, 1, 0)
                            TargetAnchorPoint = Vector2New(0, 0)
                        end
                        
                        Items["PagePlaceholder"].Instance.AnchorPoint = TargetAnchorPoint
                        Items["PagePlaceholder"]:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = TargetSize})
                        Items["PagePlaceholder"]:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = TargetPosition})
                    end
                end)
            end
            --]]

            --[[Library:Connect(UserInputService.InputBegan, function(Input)
                if tostring(Input.KeyCode) == Library.MenuKeybind or tostring(Input.UserInputType) == Library.MenuKeybind then
                    Window:SetOpen(not Window.IsOpen)
                end
            end)]]

            Window:SetCenter()
            task.wait()
            Window:SetOpen(true)
            return setmetatable(Window, Library)
        end

        Library.Category = function(self, Name)
            local Items = { } do 
                Items["Category"] = Instances:Create("TextLabel", {
                    Parent = self.Items["LeftTabsScroll"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.4000000059604645,
                    Text = Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(1, 0, 0, 15),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Category"]:AddToTheme({TextColor3 = "Text"})
                self:TrackSidebar(Items["Category"].Instance, "category", Name)
            end                
        end

        Library.TabDivider = function(self)
            local Win = self
            local divider = Instances:Create("Frame", {
                Parent = Win.Items["LeftTabsScroll"].Instance,
                Name = "\0",
                BackgroundColor3 = FromRGB(38, 36, 46),
                Size = UDim2New(1, -24, 0, 1),
                BorderSizePixel = 0,
                BackgroundTransparency = 0.42,
                ZIndex = 2
            })
            divider:AddToTheme({BackgroundColor3 = "Element"})
            Win:TrackSidebar(divider.Instance, "divider", "")
        end

        Library.Page = function(self, Data)
            Data = Data or { }

            local Page = {
                Window = self,

                Name = Data.Name or Data.name or "Page",
                Icon = Data.Icon or Data.icon or "100050851789190",
                Columns = Data.Columns or Data.columns or 2,
                TabLayoutOrder = Data.LayoutOrder or Data.layoutOrder or Data.TabLayoutOrder or 0,

                Items = { },
                ColumnsData = { },
                Sections = { },
                Active = false
            }

            local Items = { } do
                Items["Inactive"] = Instances:Create("TextButton", {
                    Parent = Page.Window.Items["LeftTabsScroll"].Instance,
                    Name = "\0",
                    LayoutOrder = Page.TabLayoutOrder,
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(0, 200, 0, 40),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(124, 163, 255)
                })  Items["Inactive"]:AddToTheme({BackgroundColor3 = "Accent"})
                Page.Window:TrackSidebar(Items["Inactive"].Instance, "page", Page.Name, Page)
                
                Instances:Create("UICorner", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })
                
                Items.Gradient = Instances:Create("UIGradient", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    Transparency = NumSequence{NumSequenceKeypoint(0, 0.41874998807907104), NumSequenceKeypoint(0.445, 0.78125), NumSequenceKeypoint(0.751, 0.9375), NumSequenceKeypoint(1, 1)}
                })

                Items["TabIndicator"] = Instances:Create("Frame", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 0.5),
                    Position = UDim2New(0, 6, 0.5, 0),
                    Size = UDim2New(0, 3, 0, 22),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    ZIndex = 4,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["TabIndicator"]:AddToTheme({BackgroundColor3 = "Accent"})
                
                Instances:Create("UICorner", {
                    Parent = Items["TabIndicator"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Items["Icon"] = Instances:Create("ImageLabel", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 18, 0, 18),
                    AnchorPoint = Vector2New(0, 0.5),
                    Image = "",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 18, 0.5, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Library:SetIcon(Items["Icon"].Instance, Page.Icon)

                Instances:Create("UIGradient", {
                    Parent = Items["Icon"].Instance,
                    Name = "\0",
                    Rotation = -115
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Page.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    AnchorPoint = Vector2New(0, 0.5),
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 44, 0.5, 0),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})      
                
                Items["Inactive"].Instance.ZIndex = 3
                for _, name in { "TabIndicator", "Text", "Icon" } do Items[name].Instance.ZIndex = 4 end
                Items["Page"] = Instances:Create(IsMobile and "Frame" or "CanvasGroup", {
                    Parent = Library.UnusedHolder.Instance,
                    Name = "\0",
                    Visible = false,
                    GroupTransparency = not IsMobile and 1 or nil,
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    Position = UDim2New(0, 0, 0, 60),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["Body"] = Instances:Create("Frame", {
                    Parent = Items["Page"].Instance,
                    Size = UDim2New(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                })

                Instances:Create("UIListLayout", {
                    Parent = Items["Body"].Instance,
                    Name = "\0",
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalFlex = Enum.UIFlexAlignment.Fill,
                    Padding = UDimNew(0, 10),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalFlex = Enum.UIFlexAlignment.Fill
                })
                
                Instances:Create("UIPadding", {
                    Parent = Items["Body"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 10),
                    PaddingBottom = UDimNew(0, 10),
                    PaddingRight = UDimNew(0, 10),
                    PaddingLeft = UDimNew(0, 10)
                })                

                for Index = 1, IsMobile and 1 or Page.Columns do
                    local NewColumn = Instances:Create("ScrollingFrame", {
                        Parent = Items["Body"].Instance,
                        Name = "\0",
                        ScrollBarImageColor3 = FromRGB(0, 0, 0),
                        Active = true,
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        ScrollBarThickness = IsMobile and 4 or 0,
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        ScrollingEnabled = true,
                        ClipsDescendants = true,
                        BorderColor3 = FromRGB(0, 0, 0),
                        BackgroundTransparency = 1,
                        Size = UDim2New(0, 100, 0, 100),
                        BackgroundColor3 = FromRGB(255, 255, 255),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        CanvasSize = UDim2New(0, 0, 0, 0)
                    })
                    NewColumn:AddToTheme({ ScrollBarImageColor3 = "Accent" })
                    
                    Instances:Create("UIListLayout", {
                        Parent = NewColumn.Instance,
                        Name = "\0",
                            Padding = UDimNew(0, 5),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Page.ColumnsData[Index] = NewColumn
                end
                if IsMobile then
                    for index = 2, Page.Columns do
                        Page.ColumnsData[index] = Page.ColumnsData[1]
                    end
                end

                Page.Items = Items
            end

            function Page:SubTab(Data)
                Data = type(Data) == "table" and Data or { Name = Data }
                local tabHeight = IsMobile and 42 or 33
                if not self.SubTabs then
                    self.SubTabs = {}
                    local stripHeight = tabHeight + 12
                    Items["Body"].Instance.Position = UDim2FromOffset(0, stripHeight + 4)
                    Items["Body"].Instance.Size = UDim2New(1, 0, 1, -stripHeight - 4)
                    Items["SubTabs"] = Instances:Create("ScrollingFrame", {
                        Parent = Items["Page"].Instance,
                        Position = UDim2FromOffset(10, 6),
                        Size = UDim2New(1, -20, 0, stripHeight),
                        CanvasSize = UDim2FromOffset(0, 0),
                        AutomaticCanvasSize = Enum.AutomaticSize.X,
                        ScrollingDirection = Enum.ScrollingDirection.X,
                        ScrollBarThickness = 3,
                        ScrollBarImageTransparency = 0.25,
                        BackgroundTransparency = 0.08,
                        BorderSizePixel = 0,
                        ClipsDescendants = true,
                        Active = true,
                        ZIndex = 4,
                    })
                    Items["SubTabs"]:AddToTheme({ BackgroundColor3 = "Background 2", ScrollBarImageColor3 = "Accent" })
                    Instances:Create("UICorner", {
                        Parent = Items["SubTabs"].Instance,
                        CornerRadius = UDimNew(0, 9),
                    })
                    Instances:Create("UIPadding", {
                        Parent = Items["SubTabs"].Instance,
                        PaddingTop = UDimNew(0, 4),
                        PaddingLeft = UDimNew(0, 4),
                        PaddingRight = UDimNew(0, 4),
                    })
                    Instances:Create("UIListLayout", {
                        Parent = Items["SubTabs"].Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDimNew(0, 6),
                    })
                end

                local tab = { Name = tostring(Data.Name or "Subtab"), Page = self, Sections = {} }
                local button = Instances:Create("TextButton", {
                    Parent = Items["SubTabs"].Instance,
                    LayoutOrder = Data.LayoutOrder or (#self.SubTabs + 1),
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2FromOffset(0, tabHeight),
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Text = "",
                    ZIndex = 5,
                })
                button:AddToTheme({ BackgroundColor3 = function()
                    if self.ActiveSubTab == tab then
                        return Library.Theme.Element:Lerp(Library.Theme.Accent, 0.22)
                    end
                    return Library.Theme.Element
                end })
                Instances:Create("UICorner", { Parent = button.Instance, CornerRadius = UDimNew(0, 7) })
                Instances:Create("UIPadding", {
                    Parent = button.Instance, PaddingLeft = UDimNew(0, 13), PaddingRight = UDimNew(0, 13),
                })
                Instances:Create("UIListLayout", {
                    Parent = button.Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDimNew(0, 7),
                })
                local stroke = Instances:Create("UIStroke", {
                    Parent = button.Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Thickness = 1,
                    Transparency = 1,
                })
                stroke:AddToTheme({ Color = "Accent" })
                local image, offset, size = Library:ResolveIcon(Data.Icon or Data.icon)
                local icon
                if image then
                    icon = Instances:Create("ImageLabel", {
                        Parent = button.Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2FromOffset(16, 16),
                        Image = image,
                        ImageRectOffset = offset,
                        ImageRectSize = size,
                        ScaleType = Enum.ScaleType.Fit,
                        ZIndex = 6,
                    })
                    icon:AddToTheme({ ImageColor3 = function()
                        return self.ActiveSubTab == tab and Library.Theme.Accent or Library.Theme.Text
                    end })
                end
                local label = Instances:Create("TextLabel", {
                    Parent = button.Instance,
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.X,
                    LayoutOrder = 1,
                    Size = UDim2FromOffset(0, tabHeight),
                    Text = tab.Name,
                    TextSize = IsMobile and 15 or 14,
                    FontFace = Library.Font,
                    ZIndex = 6,
                })
                label:AddToTheme({ TextColor3 = "Text" })
                tab.Button = button

                function tab:Refresh(hovered)
                    local active = self.Page.ActiveSubTab == self
                    button.Instance.BackgroundColor3 = active and Library.Theme.Element:Lerp(Library.Theme.Accent, 0.22) or Library.Theme.Element
                    button.Instance.BackgroundTransparency = active and 0 or (hovered and 0.32 or 1)
                    stroke.Instance.Transparency = active and 0.45 or 1
                    label.Instance.TextTransparency = active and 0 or 0.15
                    if icon then
                        icon.Instance.ImageColor3 = active and Library.Theme.Accent or Library.Theme.Text
                        icon.Instance.ImageTransparency = active and 0 or 0.18
                    end
                end

                function tab:Activate()
                    if self.Page.ActiveSubTab == self then return end
                    self.Page.ActiveSubTab = self
                    for _, sibling in ipairs(self.Page.SubTabs) do
                        local active = sibling == self
                        sibling:Refresh(false)
                        for _, section in ipairs(sibling.Sections) do
                            section.Items.Section.Instance.Visible = active
                        end
                    end
                    for _, column in ipairs(self.Page.ColumnsData) do
                        column.Instance.CanvasPosition = Vector2New(0, 0)
                    end
                end

                function tab:Section(info)
                    local data = table.clone(info or {})
                    data.SubTab = self
                    return self.Page:Section(data)
                end

                table.insert(self.SubTabs, tab)
                button:Connect("Activated", function() tab:Activate() end)
                button:OnHover(function() tab:Refresh(true) end)
                button:OnHoverLeave(function() tab:Refresh(false) end)
                tab:Refresh(false)
                if not self.ActiveSubTab then tab:Activate() end
                return tab
            end

            local Debounce = false

            function Page:InstantDeactivate()
                Items["Inactive"].Instance.BackgroundTransparency = 1
                Items["TabIndicator"].Instance.BackgroundTransparency = 1
                Items["Page"].Instance.Visible = false
                Items["Page"].Instance.Parent = Library.UnusedHolder.Instance
                if not IsMobile then Items["Page"].Instance.GroupTransparency = 1 end
                Page.Active = false
                Debounce = false
                if IsMobile then return end
                for _, Sec in Page.Sections do
                    task.spawn(function()
                        Sec:TweenElements(false, true)
                    end)
                end
            end

            function Page:Turn(Bool)
                if IsMobile then
                    if not Bool then self:InstantDeactivate(); return end
                    local panel = Items["Page"].Instance
                    panel.Position = UDim2FromOffset(0, 0)
                    panel.Parent = Page.Window.Items["Content"].Instance
                    panel.Visible = true
                    Items["Inactive"].Instance.BackgroundTransparency = 0.88
                    Items["TabIndicator"].Instance.BackgroundTransparency = 0
                    Page.Active = true
                    for _, section in Page.Sections do section:TweenElements(true) end
                    return
                end
                if Debounce then 
                    return 
                end

                Page.Active = Bool 
                Debounce = true

                local tabFade = TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

                if Page.Active then
                    Items["Page"].Instance.Visible = true
                    Items["Page"].Instance.Parent = Page.Window.Items["Content"].Instance
                    Items["Page"].Instance.GroupTransparency = 1
                    Items["Page"].Instance.Position = UDim2New(0, 0, 0, 28)

                    Items["Inactive"]:Tween(nil, {BackgroundTransparency = 0.88})
                    Items["TabIndicator"]:Tween(nil, {BackgroundTransparency = 0})

                    for _, Sec in Page.Sections do
                        task.spawn(function()
                            Sec:TweenElements(false, true)
                        end)
                    end

                    local NewTween = Tween:Create(Items["Page"].Instance, tabFade, {GroupTransparency = 0, Position = UDim2New(0, 0, 0, 0)}, true)
                    if NewTween and NewTween.Tween then
                        NewTween.Tween.Completed:Once(function()
                            if not Library then return end
                            Library:Thread(function()
                                for _, Value in Page.Sections do
                                    task.spawn(function()
                                        Value:TweenElements(true)
                                    end)
                                    task.wait(0.055)
                                end
                                Debounce = false
                            end)
                        end)
                    else
                        Debounce = false
                    end
                else
                    Items["Inactive"]:Tween(nil, {BackgroundTransparency = 1})
                    Items["TabIndicator"]:Tween(nil, {BackgroundTransparency = 1})

                    local NewTween = Tween:Create(Items["Page"].Instance, tabFade, {GroupTransparency = 1, Position = UDim2New(0, 0, 0, 36)}, true)
                    if NewTween and NewTween.Tween then
                        NewTween.Tween.Completed:Once(function()
                            if not Library then return end
                            Items["Page"].Instance.Visible = false
                            Items["Page"].Instance.Parent = Library.UnusedHolder.Instance
                            for Index, Value in Page.Sections do 
                                task.spawn(function()
                                    Value:TweenElements(false, true)
                                end)   
                            end
                            Debounce = false
                        end)
                    else
                        Items["Page"].Instance.Visible = false
                        Items["Page"].Instance.Parent = Library.UnusedHolder.Instance
                        Debounce = false
                    end
                end
            end

            Items["Inactive"]:Connect("Activated", function()
                Page.Window:ShowPage(Page)
            end)

            if #Page.Window.Pages == 0 then 
                Page:Turn(true)
            end
            
            TableInsert(Page.Window.Pages, Page)
            return setmetatable(Page, Library.Pages)
        end

        Library.DashboardPage = function(self, Data)
            Data = Data or {}

            local Window = self

            local DashPage = {
                Window = Window,
                Name = Data.Name or "Dashboard",
                Icon = Data.Icon or "100050851789190",
                Active = false,
                Pages = {},
                Sections = {},
                ColumnsData = {},
                Items = {},
                IsDashboard = true,
                WelcomeText = Data.WelcomeText or "WELCOME TO",
                HubName = Data.HubName,
                StatusText = Data.StatusText,
                Badge = Data.Badge or "PLAYER",
                Links = Data.Links or {},
                GameName = Data.GameName or "MY HUB",
                GameDescription = Data.GameDescription or "Welcome to my hub!",
                QuickAccess = Data.QuickAccess or {},
                Stats = Data.Stats or {},
                Credits = Data.Credits or {}
            }

            local AddQuickCard, ResizeQuickCards
            local DashItems = {} do
                -- Tab button (same as normal page)
                DashItems["Inactive"] = Instances:Create("TextButton", {
                    Parent = Window.Items["LeftTabsScroll"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(0, 200, 0, 40),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(124, 163, 255)
                })  DashItems["Inactive"]:AddToTheme({BackgroundColor3 = "Accent"})
                Window:TrackSidebar(DashItems["Inactive"].Instance, "page", DashPage.Name, DashPage)

                Instances:Create("UICorner", {
                    Parent = DashItems["Inactive"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                DashItems.Gradient = Instances:Create("UIGradient", {
                    Parent = DashItems["Inactive"].Instance,
                    Name = "\0",
                    Transparency = NumSequence{NumSequenceKeypoint(0, 0.41874998807907104), NumSequenceKeypoint(0.445, 0.78125), NumSequenceKeypoint(0.751, 0.9375), NumSequenceKeypoint(1, 1)}
                })

                DashItems["TabIndicator"] = Instances:Create("Frame", {
                    Parent = DashItems["Inactive"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 0.5),
                    Position = UDim2New(0, 6, 0.5, 0),
                    Size = UDim2New(0, 3, 0, 22),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    ZIndex = 4,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  DashItems["TabIndicator"]:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UICorner", {
                    Parent = DashItems["TabIndicator"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })

                DashItems["Icon"] = Instances:Create("ImageLabel", {
                    Parent = DashItems["Inactive"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 18, 0, 18),
                    AnchorPoint = Vector2New(0, 0.5),
                    Image = "",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 18, 0.5, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Library:SetIcon(DashItems["Icon"].Instance, DashPage.Icon)

                Instances:Create("UIGradient", {
                    Parent = DashItems["Icon"].Instance,
                    Name = "\0",
                    Rotation = -115
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                DashItems["Text"] = Instances:Create("TextLabel", {
                    Parent = DashItems["Inactive"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = DashPage.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    AnchorPoint = Vector2New(0, 0.5),
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 44, 0.5, 0),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  DashItems["Text"]:AddToTheme({TextColor3 = "Text"})

                DashItems["Inactive"].Instance.ZIndex = 3
                for _, name in { "TabIndicator", "Text", "Icon" } do DashItems[name].Instance.ZIndex = 4 end
                DashItems["Page"] = Instances:Create(IsMobile and "Frame" or "CanvasGroup", {
                    Parent = Library.UnusedHolder.Instance,
                    Name = "\0",
                    Visible = false,
                    GroupTransparency = not IsMobile and 1 or nil,
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    Position = UDim2New(0, 0, 0, 60),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                local scroll = Instances:Create("ScrollingFrame", {
                    Parent = DashItems["Page"].Instance,
                    Name = "DashboardScroll",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(1, 0, 1, 0),
                    ScrollBarThickness = 4,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    Active = true,
                    ClipsDescendants = true,
                    ZIndex = 2,
                })
                scroll:AddToTheme({ ScrollBarImageColor3 = "Accent" })
                local dashboardBody = scroll.Instance

                Instances:Create("UIPadding", {
                    Parent = dashboardBody,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 16),
                    PaddingBottom = UDimNew(0, 16),
                    PaddingRight = UDimNew(0, 16),
                    PaddingLeft = UDimNew(0, 16)
                })

                local AvatarImage = ""
                pcall(function()
                    AvatarImage = game.Players:GetUserThumbnailAsync(
                        LocalPlayer.UserId,
                        Enum.ThumbnailType.HeadShot,
                        Enum.ThumbnailSize.Size420x420
                    )
                end)

                DashItems["HeroRow"] = Instances:Create("Frame", {
                    Parent = dashboardBody,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 190),
                    Position = UDim2New(0, 0, 0, 0),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                local LeftCol = Instances:Create("Frame", {
                    Parent = DashItems["HeroRow"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 0),
                    Size = UDim2New(0.57, -8, 1, 0),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                DashItems["WelcomeLabel"] = Instances:Create("TextLabel", {
                    Parent = LeftCol.Instance,
                    Name = "\0",
                    FontFace = Library.Fonts.Light,
                    TextColor3 = FromRGB(160, 158, 180),
                    Text = DashPage.WelcomeText,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 16),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 0),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 12,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                DashItems["HubName"] = Instances:Create("TextLabel", {
                    Parent = LeftCol.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    Text = DashPage.HubName or Window.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 38),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 18),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 30,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIGradient", {
                    Parent = DashItems["HubName"].Instance,
                    Name = "\0",
                    Rotation = -90
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                DashItems["StatusText"] = Instances:Create("TextLabel", {
                    Parent = LeftCol.Instance,
                    Name = "\0",
                    FontFace = Library.Fonts.Light,
                    TextColor3 = FromRGB(120, 118, 145),
                    Text = DashPage.StatusText or Window.SubName,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 16),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 62),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 13,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                DashItems["LinksRow"] = Instances:Create("Frame", {
                    Parent = LeftCol.Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 86),
                    Size = UDim2New(1, 0, 0, 30),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIListLayout", {
                    Parent = DashItems["LinksRow"].Instance,
                    Name = "\0",
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDimNew(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                for _, link in DashPage.Links do
                    local linkBtn = Instances:Create("TextButton", {
                        Parent = DashItems["LinksRow"].Instance,
                        Name = "\0",
                        AutoButtonColor = false,
                        Text = "",
                        BorderSizePixel = 0,
                        Size = UDim2New(0, 30, 0, 30),
                        ZIndex = 3,
                        BackgroundTransparency = 0.1,
                        BackgroundColor3 = FromRGB(30, 28, 38)
                    })  linkBtn:AddToTheme({BackgroundColor3 = "Element"})

                    local linkHoverRing = Instances:Create("Frame", {
                        Parent = linkBtn.Instance,
                        Name = "\0",
                        Active = false,
                        AnchorPoint = Vector2New(0.5, 0.5),
                        Position = UDim2New(0.5, 0, 0.5, 0),
                        Size = UDim2New(1, 8, 1, 8),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 1,
                        BackgroundColor3 = FromRGB(100, 149, 255)
                    })
                    linkHoverRing:AddToTheme({BackgroundColor3 = "Accent"})
                    Instances:Create("UICorner", {
                        Parent = linkHoverRing.Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(1, 0)
                    })

                    Instances:Create("UICorner", {
                        Parent = linkBtn.Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(1, 0)
                    })

                    local linkStroke = Instances:Create("UIStroke", {
                        Parent = linkBtn.Instance,
                        Name = "\0",
                        Thickness = 2.25,
                        LineJoinMode = Enum.LineJoinMode.Round,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Transparency = 1,
                    }):AddToTheme({Color = "Accent"})

                    local linkIcon = Instances:Create("ImageLabel", {
                        Parent = linkBtn.Instance,
                        Name = "\0",
                        AnchorPoint = Vector2New(0.5, 0.5),
                        Position = UDim2New(0.5, 0, 0.5, 0),
                        Size = UDim2New(0, 16, 0, 16),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 4,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })
                    Library:SetIcon(linkIcon.Instance, link.Icon or "link")
                    Instances:Create("UIGradient", {
                        Parent = linkIcon.Instance,
                        Name = "\0",
                        Rotation = -115
                    }):AddToTheme({Color = function()
                        return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                    end})

                    linkBtn:Connect("Activated", function()
                        if link.Callback then Library:SafeCall(link.Callback) end
                    end)
                    linkBtn:OnHover(function()
                        linkBtn:Tween(TweenInfo.new(0.2, Enum.EasingStyle.Quart), {BackgroundTransparency = 0})
                        linkHoverRing:Tween(TweenInfo.new(0.2, Enum.EasingStyle.Quart), {BackgroundTransparency = 0.35})
                        if linkStroke and linkStroke.Instance then
                            TweenService:Create(linkStroke.Instance, TweenInfo.new(0.2, Enum.EasingStyle.Quart), {Transparency = 0.06}):Play()
                        end
                    end)
                    linkBtn:OnHoverLeave(function()
                        linkBtn:Tween(TweenInfo.new(0.2, Enum.EasingStyle.Quart), {BackgroundTransparency = 0.1})
                        linkHoverRing:Tween(TweenInfo.new(0.2, Enum.EasingStyle.Quart), {BackgroundTransparency = 1})
                        if linkStroke and linkStroke.Instance then
                            TweenService:Create(linkStroke.Instance, TweenInfo.new(0.25, Enum.EasingStyle.Quart), {Transparency = 1}):Play()
                        end
                    end)
                    linkBtn:Connect("InputBegan", function(inp)
                        if inp.UserInputType == Enum.UserInputType.Touch and linkStroke and linkStroke.Instance then
                            TweenService:Create(linkStroke.Instance, TweenInfo.new(0.15, Enum.EasingStyle.Quart), {Transparency = 0.06}):Play()
                        end
                    end)
                    linkBtn:Connect("InputEnded", function(inp)
                        if inp.UserInputType == Enum.UserInputType.Touch and linkStroke and linkStroke.Instance then
                            TweenService:Create(linkStroke.Instance, TweenInfo.new(0.22, Enum.EasingStyle.Quart), {Transparency = 1}):Play()
                        end
                    end)
                    if link.Tooltip then
                        Library:AttachTooltip(linkBtn.Instance, link.Tooltip)
                    end
                end

                local function addDivider(parent, y, width)
                    local line = Instances:Create("Frame", {
                        Parent = parent,
                        Name = "DashboardDivider",
                        Position = UDim2FromOffset(0, y),
                        Size = UDim2New(width, 0, 0, 2),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3.new(1, 1, 1),
                        ZIndex = 2,
                    })
                    Instances:Create("UIGradient", {
                        Parent = line.Instance,
                        Transparency = NumSequence({
                            NumSequenceKeypoint(0, 0.28),
                            NumSequenceKeypoint(0.72, 0.48),
                            NumSequenceKeypoint(1, 1),
                        }),
                    }):AddToTheme({ Color = function()
                        return RGBSequence(Library.Theme.Accent, Library.Theme.Outline)
                    end })
                    return line
                end

                addDivider(LeftCol.Instance, 120, 1)

                DashItems["GameName"] = Instances:Create("TextLabel", {
                    Parent = LeftCol.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(245, 244, 255),
                    Text = DashPage.GameName,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 28),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 126),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 22,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  DashItems["GameName"]:AddToTheme({TextColor3 = "Text"})

                DashItems["GameDesc"] = Instances:Create("TextLabel", {
                    Parent = LeftCol.Instance,
                    Name = "\0",
                    FontFace = Library.Fonts.Light,
                    TextColor3 = FromRGB(120, 118, 148),
                    Text = DashPage.GameDescription,
                    Size = UDim2New(1, 0, 0, 28),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 156),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    TextWrapped = true,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 12,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                local RightCol = Instances:Create("Frame", {
                    Parent = DashItems["HeroRow"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.59, 0, 0, 0),
                    Size = UDim2New(0.41, 0, 1, 0),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                DashItems["AvatarRing"] = Instances:Create("Frame", {
                    Parent = RightCol.Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(1, 0),
                    Position = UDim2New(1, 0, 0, 0),
                    Size = UDim2New(0, 58, 0, 58),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(40, 38, 48)
                })  DashItems["AvatarRing"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = DashItems["AvatarRing"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })

                Instances:Create("UIStroke", {
                    Parent = DashItems["AvatarRing"].Instance,
                    Name = "\0",
                    Thickness = 2
                }):AddToTheme({Color = "Accent"})

                DashItems["Avatar"] = Instances:Create("ImageLabel", {
                    Parent = DashItems["AvatarRing"].Instance,
                    Name = "\0",
                    Image = AvatarImage,
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    Size = UDim2New(1, -4, 1, -4),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UICorner", {
                    Parent = DashItems["Avatar"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })

                DashItems["AnonIcon"] = Instances:Create("ImageLabel", {
                    Parent = DashItems["AvatarRing"].Instance,
                    Name = "\0",
                    Visible = false,
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    Size = UDim2New(0, 28, 0, 28),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ImageColor3 = FromRGB(255, 255, 255),
                    ZIndex = 4,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                Library:SetIcon(DashItems["AnonIcon"].Instance, "hat-glasses")
                Instances:Create("UIGradient", {
                    Parent = DashItems["AnonIcon"].Instance,
                    Name = "\0",
                    Rotation = -115
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                local shownName = LocalPlayer.DisplayName
                if shownName == "" then
                    shownName = LocalPlayer.Name
                end

                DashItems["PlayerName"] = Instances:Create("TextLabel", {
                    Parent = RightCol.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(225, 223, 240),
                    Text = shownName,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 18),
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2New(1, 0),
                    Position = UDim2New(1, 0, 0, 64),
                    TextXAlignment = Enum.TextXAlignment.Right,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  DashItems["PlayerName"]:AddToTheme({TextColor3 = "Text"})

                Library:BindAnonymous(function(Enabled)
                    DashItems["Avatar"].Instance.Visible = not Enabled
                    DashItems["AnonIcon"].Instance.Visible = Enabled
                    DashItems["PlayerName"].Instance.Text = Enabled and "Anonymous" or shownName
                end)

                DashItems["Badge"] = Instances:Create("TextLabel", {
                    Parent = RightCol.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    Text = " " .. (DashPage.Badge or "PLAYER") .. " ",
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 20),
                    BackgroundTransparency = 0,
                    AnchorPoint = Vector2New(1, 0),
                    Position = UDim2New(1, 0, 0, 86),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    TextSize = 11,
                    BackgroundColor3 = FromRGB(100, 140, 255)
                })  DashItems["Badge"]:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UICorner", {
                    Parent = DashItems["Badge"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })

                DashItems["StatsContainer"] = Instances:Create("Frame", {
                    Parent = RightCol.Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2New(1, 0),
                    Position = UDim2New(1, 0, 0, 114),
                    Size = UDim2New(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIListLayout", {
                    Parent = DashItems["StatsContainer"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 5),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                DashItems["StatItems"] = {}

                local function AddStat(Name, GetValue, Icon)
                    local statFrame = Instances:Create("Frame", {
                        Parent = DashItems["StatsContainer"].Instance,
                        Name = "\0",
                        BackgroundTransparency = 1,
                        Size = UDim2New(1, 0, 0, 18),
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })

                    local statIcon = Instances:Create("ImageLabel", {
                        Parent = statFrame.Instance,
                        Name = "\0",
                        AnchorPoint = Vector2New(0, 0.5),
                        Position = UDim2New(0, 0, 0.5, 0),
                        Size = UDim2New(0, 13, 0, 13),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 3,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })
                    Library:SetIcon(statIcon.Instance, Icon or "activity")
                    Instances:Create("UIGradient", {
                        Parent = statIcon.Instance,
                        Name = "\0",
                        Rotation = -115
                    }):AddToTheme({Color = function()
                        return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                    end})

                    Instances:Create("TextLabel", {
                        Parent = statFrame.Instance,
                        Name = "\0",
                        FontFace = Library.Fonts.Light,
                        TextColor3 = FromRGB(100, 98, 125),
                        Text = StringLower(Name),
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2New(0, 0, 1, 0),
                        BackgroundTransparency = 1,
                        Position = UDim2New(0, 18, 0, 0),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        TextSize = 12,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })

                    local statVal = Instances:Create("TextLabel", {
                        Parent = statFrame.Instance,
                        Name = "\0",
                        FontFace = Library.Font,
                        TextColor3 = FromRGB(215, 215, 235),
                        Text = "—",
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2New(0, 0, 1, 0),
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2New(1, 0),
                        Position = UDim2New(1, 0, 0, 0),
                        TextXAlignment = Enum.TextXAlignment.Right,
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        TextSize = 12,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })  statVal:AddToTheme({TextColor3 = "Text"})

                    DashItems["StatItems"][Name] = {
                        Frame = statFrame,
                        Value = statVal,
                        GetValue = GetValue
                    }
                end

                for _, StatData in DashPage.Stats do
                    AddStat(StatData.Name or "Stat", StatData.GetValue, StatData.Icon)
                end

                if #DashPage.Stats > 0 then
                    Library:Connect(RunService.Heartbeat, function()
                        for _, StatInfo in DashItems["StatItems"] do
                            if StatInfo.GetValue then
                                local ok, val = pcall(StatInfo.GetValue)
                                if ok and val ~= nil then
                                    StatInfo.Value.Instance.Text = tostring(val)
                                end
                            end
                        end
                    end)
                end

                local details = Instances:Create("Frame", {
                    Parent = dashboardBody,
                    Name = "DashboardDetails",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 0),
                    ZIndex = 2,
                }).Instance

                DashItems["Sep1"] = addDivider(details, 0, 1)
                local qaLabelY = 12
                if #DashPage.Credits > 0 then
                    Instances:Create("TextLabel", {
                        Parent = details,
                        Name = "\0",
                        FontFace = Library.Fonts.Light,
                        TextColor3 = FromRGB(80, 78, 102),
                        Text = "CREDITS",
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2New(0, 0, 0, 16),
                        BackgroundTransparency = 1,
                        Position = UDim2FromOffset(0, qaLabelY),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        TextSize = 11,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })

                    local creditsRow = Instances:Create("Frame", {
                        Parent = details,
                        Name = "\0",
                        BackgroundTransparency = 1,
                        Position = UDim2FromOffset(0, qaLabelY + 22),
                        Size = UDim2New(1, 0, 0, #DashPage.Credits * 20),
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })
                    Instances:Create("UIListLayout", {
                        Parent = creditsRow.Instance,
                        Name = "\0",
                        FillDirection = Enum.FillDirection.Vertical,
                        Padding = UDimNew(0, 2),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    })

                    for index, credit in DashPage.Credits do
                        local row = Instances:Create("Frame", {
                            Parent = creditsRow.Instance,
                            Name = "\0",
                            BackgroundTransparency = 1,
                            Size = UDim2New(1, 0, 0, 18),
                            BorderSizePixel = 0,
                            LayoutOrder = index,
                            ZIndex = 2,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })
                        Instances:Create("UIListLayout", {
                            Parent = row.Instance,
                            Name = "\0",
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = UDimNew(0, 8),
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        })
                        Instances:Create("TextLabel", {
                            Parent = row.Instance,
                            Name = "\0",
                            FontFace = Library.Font,
                            TextColor3 = FromRGB(225, 223, 240),
                            Text = tostring(credit.Name or credit.name or ""),
                            Size = UDim2New(0.42, -4, 1, 0),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            LayoutOrder = 1,
                            ZIndex = 2,
                            TextSize = 13,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        }):AddToTheme({TextColor3 = "Text"})
                        Instances:Create("TextLabel", {
                            Parent = row.Instance,
                            Name = "\0",
                            FontFace = Library.Fonts.Light,
                            TextColor3 = FromRGB(120, 118, 145),
                            Text = tostring(credit.Role or credit.role or ""),
                            Size = UDim2New(0.58, -4, 1, 0),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            LayoutOrder = 2,
                            ZIndex = 2,
                            TextSize = 12,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })
                    end

                    qaLabelY += 22 + #DashPage.Credits * 20 + 12
                    DashItems["Sep2"] = addDivider(details, qaLabelY, 1)
                    qaLabelY += 12
                end

                DashItems["QASep"] = Instances:Create("TextLabel", {
                    Parent = details,
                    Name = "\0",
                    FontFace = Library.Fonts.Light,
                    TextColor3 = FromRGB(80, 78, 102),
                    Text = "QUICK ACCESS",
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 16),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, qaLabelY),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 11,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                DashItems["QARow"] = Instances:Create("Frame", {
                    Parent = details,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, qaLabelY + 22),
                    Size = UDim2New(1, 0, 0, 0),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                local gap = 12
                local grid = Instances:Create("UIGridLayout", {
                    Parent = DashItems["QARow"].Instance,
                    CellPadding = UDim2FromOffset(gap, gap),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }).Instance
                local scaleItem = Window.Items[IsMobile and "MobileUIScale" or "IntroScale"]
                local scale = typeof(scaleItem) == "Instance" and scaleItem or (scaleItem and scaleItem.Instance)
                for _, name in { "WelcomeLabel", "HubName", "StatusText", "GameName" } do
                    local label = DashItems[name].Instance
                    label.AutomaticSize = Enum.AutomaticSize.None
                    label.Size = UDim2New(1, 0, 0, label.Size.Y.Offset)
                    label.TextTruncate = Enum.TextTruncate.AtEnd
                end

                local description = DashItems["GameDesc"].Instance
                ResizeQuickCards = function()
                    local factor = scale and scale.Scale or 1
                    local viewport = dashboardBody.AbsoluteSize / factor
                    local width = math.max(0, viewport.X - 32)
                    local compact = width < 450
                    local statHeight = math.max(0, #DashPage.Stats * 23 - 5)
                    local profile = compact and 66 + statHeight or 114 + statHeight
                    local introHeight = math.max(186, 156 + math.ceil(description.AbsoluteSize.Y / factor))
                    local heroHeight = compact and introHeight + 16 + profile or math.max(introHeight, profile)

                    DashItems["HeroRow"].Instance.Size = UDim2New(1, 0, 0, heroHeight)
                    LeftCol.Instance.Size = compact and UDim2New(1, 0, 0, introHeight) or UDim2New(0.57, -8, 0, introHeight)
                    RightCol.Instance.Position = compact and UDim2FromOffset(0, introHeight + 16) or UDim2New(0.59, 0, 0, 0)
                    RightCol.Instance.Size = UDim2New(compact and 1 or 0.41, 0, 0, profile)
                    DashItems["HubName"].Instance.TextSize = compact and 24 or 30
                    DashItems["GameName"].Instance.TextSize = compact and 18 or 22

                    local avatar = DashItems["AvatarRing"].Instance
                    local badge = DashItems["Badge"].Instance
                    local playerName = DashItems["PlayerName"].Instance
                    avatar.AnchorPoint = Vector2New(compact and 0 or 1, 0)
                    avatar.Position = UDim2New(compact and 0 or 1, 0, 0, 0)
                    badge.AnchorPoint = avatar.AnchorPoint
                    badge.Position = UDim2New(compact and 0 or 1, compact and 70 or 0, 0, compact and 30 or 86)
                    playerName.AnchorPoint = avatar.AnchorPoint
                    playerName.AutomaticSize = Enum.AutomaticSize.None
                    playerName.Size = UDim2New(1, compact and -70 or 0, 0, 18)
                    playerName.Position = UDim2New(compact and 0 or 1, compact and 70 or 0, 0, compact and 6 or 64)
                    playerName.TextXAlignment = compact and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right
                    playerName.TextTruncate = Enum.TextTruncate.AtEnd
                    DashItems["StatsContainer"].Instance.Position = UDim2New(1, 0, 0, compact and 66 or 114)

                    local minCardWidth = IsMobile and 116 or 144
                    local columns = math.clamp(math.floor((width + gap) / (minCardWidth + gap)), 1, 3)
                    columns = math.min(columns, math.max(1, #DashPage.QuickAccess))
                    local rows = math.ceil(#DashPage.QuickAccess / columns)
                    local cardHeight = math.clamp(math.floor((viewport.Y - heroHeight - qaLabelY - 70) / math.max(1, rows)), 152, 224)
                    local height = rows * cardHeight + math.max(0, rows - 1) * gap
                    grid.FillDirectionMaxCells = columns
                    grid.CellSize = UDim2New(1 / columns, -(gap * (columns - 1) + 2) / columns, 0, cardHeight)
                    local detailsTop = heroHeight + 14
                    local detailsHeight = qaLabelY + 22 + height
                    details.Position = UDim2FromOffset(0, detailsTop)
                    details.Size = UDim2New(1, 0, 0, detailsHeight)
                    DashItems["QARow"].Instance.Size = UDim2New(1, 0, 0, height)
                    dashboardBody.CanvasSize = UDim2FromOffset(0, detailsTop + detailsHeight + 32)
                end
                Library:Connect(dashboardBody:GetPropertyChangedSignal("AbsoluteSize"), ResizeQuickCards)
                Library:Connect(description:GetPropertyChangedSignal("AbsoluteSize"), ResizeQuickCards)

                DashItems["QACards"] = {}

                AddQuickCard = function(CardData, Index)
                    local card = Instances:Create("TextButton", {
                        Parent = DashItems["QARow"].Instance,
                        Name = "\0",
                        AutoButtonColor = false,
                        Text = "",
                        BackgroundColor3 = FromRGB(22, 21, 26),
                        BorderSizePixel = 0,
                        LayoutOrder = Index,
                        ZIndex = 2,
                        BackgroundTransparency = 0
                    })  card:AddToTheme({BackgroundColor3 = "Section Background 2"})

                    Instances:Create("UICorner", {
                        Parent = card.Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 6)
                    })

                    local cardStroke = Instances:Create("UIStroke", {
                        Parent = card.Instance,
                        Name = "\0",
                        Color = FromRGB(38, 36, 46),
                        Thickness = 1,
                        Transparency = 0
                    })

                    local cardIcon = Instances:Create("ImageLabel", {
                        Parent = card.Instance,
                        Name = "\0",
                        AnchorPoint = Vector2New(0.5, 0),
                        Position = UDim2New(0.5, 0, 0.5, -54),
                        Size = UDim2FromOffset(32, 32),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 3,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })
                    Library:SetIcon(cardIcon.Instance, CardData.Icon or "layout-grid")
                    Instances:Create("UIGradient", {
                        Parent = cardIcon.Instance,
                        Name = "\0",
                        Rotation = -115
                    }):AddToTheme({Color = function()
                        return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                    end})

                    Instances:Create("TextLabel", {
                        Parent = card.Instance,
                        Name = "\0",
                        FontFace = Library.Font,
                        TextColor3 = FromRGB(225, 224, 240),
                        Text = CardData.Name or "Tab",
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        Size = UDim2New(1, -20, 0, 18),
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2New(0.5, 0),
                        Position = UDim2New(0.5, 0, 0.5, -14),
                        TextXAlignment = Enum.TextXAlignment.Center,
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        TextSize = 14,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })

                    Instances:Create("TextLabel", {
                        Parent = card.Instance,
                        Name = "\0",
                        FontFace = Library.Fonts.Light,
                        TextColor3 = FromRGB(100, 98, 130),
                        Text = CardData.Description or "",
                        Size = UDim2New(1, -20, 0, 32),
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2New(0.5, 0),
                        Position = UDim2New(0.5, 0, 0.5, 10),
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextWrapped = true,
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        TextSize = 12,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })

                    card:OnHover(function()
                        card:Tween(TweenInfo.new(0.2, Enum.EasingStyle.Quart), {BackgroundColor3 = FromRGB(30, 28, 36)})
                        Tween:Create(cardStroke, TweenInfo.new(0.2, Enum.EasingStyle.Quart), {Color = Library.Theme.Accent, Transparency = 0}, true)
                    end)
                    card:OnHoverLeave(function()
                        card:Tween(TweenInfo.new(0.2, Enum.EasingStyle.Quart), {BackgroundColor3 = Library.Theme["Section Background 2"]})
                        Tween:Create(cardStroke, TweenInfo.new(0.2, Enum.EasingStyle.Quart), {Color = FromRGB(38, 36, 46), Transparency = 0}, true)
                    end)

                    card:Connect("Activated", function()
                        if type(CardData.Tab) == "table" and CardData.Tab.Turn then
                            DashPage.Window:ShowPage(CardData.Tab)
                        elseif type(CardData.Callback) == "function" then
                            Library:SafeCall(CardData.Callback)
                        end
                    end)

                    DashItems["QACards"][Index] = card
                    DashPage._searchCards = DashPage._searchCards or {}
                    TableInsert(DashPage._searchCards, {
                        Instance = card.Instance,
                        Label = StringLower(tostring(CardData.Name or "") .. " " .. tostring(CardData.Description or "")),
                    })
                end

                for i, CardData in DashPage.QuickAccess do
                    AddQuickCard(CardData, i)
                end
                ResizeQuickCards()

                DashPage.Items = DashItems
            end

            local DashDebounce = false

            function DashPage:InstantDeactivate()
                DashItems["Inactive"].Instance.BackgroundTransparency = 1
                DashItems["TabIndicator"].Instance.BackgroundTransparency = 1
                DashItems["Page"].Instance.Visible = false
                DashItems["Page"].Instance.Parent = Library.UnusedHolder.Instance
                if not IsMobile then DashItems["Page"].Instance.GroupTransparency = 1 end
                DashPage.Active = false
                DashDebounce = false
            end

            function DashPage:Turn(Bool)
                if IsMobile then
                    if not Bool then self:InstantDeactivate(); return end
                    local panel = DashItems["Page"].Instance
                    panel.Position = UDim2FromOffset(0, 0)
                    panel.Parent = DashPage.Window.Items["Content"].Instance
                    panel.Visible = true
                    DashItems["Inactive"].Instance.BackgroundTransparency = 0.88
                    DashItems["TabIndicator"].Instance.BackgroundTransparency = 0
                    DashPage.Active = true
                    return
                end
                if DashDebounce then return end
                DashPage.Active = Bool
                DashDebounce = true

                local dti = TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

                if Bool then
                    DashItems["Page"].Instance.Visible = true
                    DashItems["Page"].Instance.Parent = DashPage.Window.Items["Content"].Instance
                    DashItems["Page"].Instance.GroupTransparency = 1
                    DashItems["Page"].Instance.Position = UDim2New(0, 0, 0, 28)

                    DashItems["Inactive"]:Tween(nil, {BackgroundTransparency = 0.88})
                    DashItems["TabIndicator"]:Tween(nil, {BackgroundTransparency = 0})

                    local NewTween = Tween:Create(DashItems["Page"].Instance, dti, {GroupTransparency = 0, Position = UDim2New(0, 0, 0, 0)}, true)
                    if NewTween and NewTween.Tween then
                        NewTween.Tween.Completed:Once(function()
                            DashDebounce = false
                        end)
                    else
                        DashDebounce = false
                    end
                else
                    DashItems["Inactive"]:Tween(nil, {BackgroundTransparency = 1})
                    DashItems["TabIndicator"]:Tween(nil, {BackgroundTransparency = 1})

                    local NewTween = Tween:Create(DashItems["Page"].Instance, dti, {GroupTransparency = 1, Position = UDim2New(0, 0, 0, 36)}, true)
                    if NewTween and NewTween.Tween then
                        NewTween.Tween.Completed:Once(function()
                            if not Library then return end
                            DashItems["Page"].Instance.Visible = false
                            DashItems["Page"].Instance.Parent = Library.UnusedHolder.Instance
                            DashDebounce = false
                        end)
                    else
                        DashItems["Page"].Instance.Visible = false
                        DashItems["Page"].Instance.Parent = Library.UnusedHolder.Instance
                        DashDebounce = false
                    end
                end
            end

            -- Methods to update dashboard content at runtime
            function DashPage:SetGameName(Name)
                DashItems["GameName"].Instance.Text = tostring(Name)
            end

            function DashPage:SetGameDescription(Desc)
                DashItems["GameDesc"].Instance.Text = tostring(Desc)
            end

            function DashPage:SetStat(Name, Value)
                if DashItems["StatItems"] and DashItems["StatItems"][Name] then
                    DashItems["StatItems"][Name].Value.Instance.Text = tostring(Value)
                end
            end

            function DashPage:AddCard(CardData)
                local idx = #DashItems["QACards"] + 1
                TableInsert(DashPage.QuickAccess, CardData)
                AddQuickCard(CardData, idx)
                ResizeQuickCards()
            end

            DashItems["Inactive"]:Connect("Activated", function()
                DashPage.Window:ShowPage(DashPage)
            end)

            if #DashPage.Window.Pages == 0 then
                DashPage:Turn(true)
            end

            TableInsert(DashPage.Window.Pages, DashPage)
            return DashPage
        end

        Library.Pages.GlobalChat = function(self, Side)
            local GlobalChat = { }
            Library.GlobalChatt = GlobalChat

            local Items = { } do 
                Items["GlobalChat"] = Instances:Create("Frame", {
                    Parent = self.ColumnsData[Side].Instance,
                    Name = "\0",
                    BackgroundTransparency = 0.30000001192092896,
                    Position = UDim2New(0,0,0,0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 1, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 25, 29)
                })  Items["GlobalChat"]:AddToTheme({BackgroundColor3 = "Section Background 2"})

                Items["GlobalChat"]:MakeDraggable()
                
                Instances:Create("UICorner", {
                    Parent = Items["GlobalChat"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 6)
                })
                
                Items["Title"] = Instances:Create("TextLabel", {
                    Parent = Items["GlobalChat"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "GLOBAL CHAT",
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 12, 0, 13),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 16,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Title"]:AddToTheme({TextColor3 = "Text"})
                
                Items["SubTitle"] = Instances:Create("TextLabel", {
                    Parent = Items["GlobalChat"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.4000000059604645,
                    Text = "Chat with other users here.",
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 14, 0, 30),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["SubTitle"]:AddToTheme({TextColor3 = "Text"})
                
                Items["Message"] = Instances:Create("Frame", {
                    Parent = Items["GlobalChat"].Instance,
                    Name = "\0",
                    Active = true,
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 1),
                    Selectable = true,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 12, 1, -12),
                    Size = UDim2New(1, -66, 0, 32),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["Message"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Message"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })
                
                Items["Background"] = Instances:Create("Frame", {
                    Parent = Items["Message"].Instance,
                    Name = "\0",
                    Active = true,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 1, 0),
                    Selectable = true,
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["Background"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })
                
                Items["Input"] = Instances:Create("TextBox", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    ZIndex = 2,
                    Size = UDim2New(1, -20, 0, 15),
                    Position = UDim2New(0, 10, 0, 8),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    PlaceholderColor3 = FromRGB(185, 185, 185),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    PlaceholderText = "Message...",
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Input"]:AddToTheme({TextColor3 = "Text"})
                
                Items["SendButton"] = Instances:Create("TextButton", {
                    Parent = Items["GlobalChat"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(1, 1),
                    Position = UDim2New(1, -12, 1, -12),
                    Size = UDim2New(0, 32, 0, 32),
                    BorderSizePixel = 0,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["SendButton"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["SendButton"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })
                
                Items["SendIcon"] = Instances:Create("ImageLabel", {
                    Parent = Items["SendButton"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ImageTransparency = 0.2,
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Image = "rbxassetid://101636617799068",
                    BackgroundTransparency = 1,
                    ZIndex = 3,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    Size = UDim2New(0, 22, 0, 22),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Accent"] = Instances:Create("Frame", {
                    Parent = Items["SendButton"].Instance,
                    Name = "\0",
                    Size = UDim2New(0, 0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Position = UDim2New(0.5, 0, 0.5, 0)
                })  --Items["Accent"]:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UICorner", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    Enabled = true,
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                Items["SendButton"]:OnHover(function()
                    Items["Accent"]:Tween(TweenInfo.new(Library.Tween.Time+0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(1, 0, 1, 0), BackgroundTransparency = 0})
                end)

                Items["SendButton"]:OnHoverLeave(function()
                    Items["Accent"]:Tween(TweenInfo.new(Library.Tween.Time+0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(0, 0, 0, 0), BackgroundTransparency = 1})
                end)
                
                Items["Messages"] = Instances:Create("ScrollingFrame", {
                    Parent = Items["GlobalChat"].Instance,
                    Name = "\0",
                    ScrollBarImageColor3 = FromRGB(124, 163, 255),
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = 2,
                    Size = UDim2New(1, -24, 1, -115),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 12, 0, 60),
                    BackgroundColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    CanvasSize = UDim2New(0, 0, 0, 0)
                })  Items["Messages"]:AddToTheme({ScrollBarImageColor3 = "Accent"})
                
                Instances:Create("UIListLayout", {
                    Parent = Items["Messages"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 5),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Instances:Create("UIPadding", {
                    Parent = Items["Messages"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 0),
                    PaddingBottom = UDimNew(0, 0),
                    PaddingRight = UDimNew(0, 10),
                    PaddingLeft = UDimNew(0, 0)
                })

                Items["Status"] = Instances:Create("Frame", {
                    Parent = Items["GlobalChat"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, -12, 0, 10),
                    Size = UDim2New(0, 100, 0, 20),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["StatusCircle"] = Instances:Create("Frame", {
                    Parent = Items["Status"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(1, 0.5),
                    Position = UDim2New(1, 0, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 12, 0, 12),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 210, 62)
                })

                Items["Glow"] = Instances:Create("ImageLabel", {
                    Parent = Items["StatusCircle"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 210, 62),
                    ScaleType = Enum.ScaleType.Slice,
                    ImageTransparency = 0.30000001192092896,
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundColor3 = FromRGB(255, 255, 255),
                    Size = UDim2New(1, 8, 1, 8),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Image = "http://www.roblox.com/asset/?id=18245826428",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    SliceCenter = RectNew(Vector2New(21, 21), Vector2New(79, 79))
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["StatusCircle"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Items["StatusText"] = Instances:Create("TextLabel", {
                    Parent = Items["Status"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 210, 62),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "67 Active | Connected",
                    AnchorPoint = Vector2New(1, 0.5),
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, -20, 0.5, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })                
            end

            function GlobalChat:SetVisibility(Bool)
                Items["GlobalChat"].Instance.Visible = Bool
                Items["GlobalChat"].Instance.Parent = Bool and Data.MainFrame.Instance or Library.UnusedHolder
            end

            function GlobalChat:SetStatus(Text, Color)
                Items["StatusText"].Instance.Text = Text
                Items["StatusText"].Instance.TextColor3 = Color
                Items["StatusCircle"].Instance.BackgroundColor3 = Color
            end

            function GlobalChat:SetStatusText(Text)
                if not Done then
                    Items["StatusText"].Instance.TextColor3 = FromRGB(62, 255, 91)
                    Items["Glow"].Instance.ImageColor3 = FromRGB(62, 255, 91)
                    Items["StatusCircle"].Instance.BackgroundColor3 = FromRGB(62, 255, 91)
                    Done = true
                end
                Items["StatusText"].Instance.Text = Text
            end

            local OnMessagePressed            

            function GlobalChat:OnMessageSendPressed(Func)
                OnMessagePressed = Func
            end

            function GlobalChat:GetTypedMessage()
                return Items["Input"].Instance.Text
            end

            function GlobalChat:ClearText()
                Items["Input"].Instance.Text = ""
            end

            function GlobalChat:SendMessage(Avatar, Username, Message, IsLocalPlayer)
                local SubItems = { } do
                    if not IsLocalPlayer then
                        SubItems["Message1"] = Instances:Create("Frame", {
                            Parent = Items["Messages"].Instance,
                            Name = "\0",
                            BackgroundTransparency = 1,
                            Size = UDim2New(1, 0, 0, 45),
                            ZIndex = 2,
                            BorderColor3 = FromRGB(0, 0, 0),
                            BorderSizePixel = 0,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })

                        SubItems["PlayerName"] = Instances:Create("TextLabel", {
                            Parent = SubItems["Message1"].Instance,
                            Name = "\0",
                            FontFace = Library.Font,
                            TextColor3 = FromRGB(240, 240, 240),
                            BorderColor3 = FromRGB(0, 0, 0),
                            Text = Username,
                            Size = UDim2New(0, 0, 0, 15),
                            BackgroundTransparency = 1,
                            RichText = true,
                            Position = UDim2New(0, 38, 0, 0),
                            TextTransparency = 0.3,
                            BorderSizePixel = 0,
                            ZIndex = 2,
                            AutomaticSize = Enum.AutomaticSize.X,
                            TextSize = 14,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })  SubItems["PlayerName"]:AddToTheme({TextColor3 = "Text"})

                        SubItems["RealMessage"] = Instances:Create("Frame", {
                            Parent = SubItems["Message1"].Instance,
                            Name = "\0",
                            Position = UDim2New(0, 38, 0, 20),
                            BorderColor3 = FromRGB(0, 0, 0),
                            BorderSizePixel = 0,
                            ZIndex = 2,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            BackgroundColor3 = FromRGB(27, 25, 29)
                        })  SubItems["RealMessage"]:AddToTheme({BackgroundColor3 = "Background"})

                        Instances:Create("UISizeConstraint", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            MaxSize = Vector2New(370, 70)
                        })

                        Instances:Create("UICorner", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            CornerRadius = UDimNew(0, 4)
                        })

                        SubItems["MessageText"] = Instances:Create("TextLabel", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            FontFace = Library.Font,
                            TextColor3 = FromRGB(240, 240, 240),
                            BorderColor3 = FromRGB(0, 0, 0),
                            Text = Message,
                            BackgroundTransparency = 1,
                            TextWrapped = true,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            BorderSizePixel = 0,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            TextSize = 14,
                            ZIndex = 2,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })  SubItems["MessageText"]:AddToTheme({TextColor3 = "Text"})

                        Instances:Create("UIPadding", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            PaddingTop = UDimNew(0, 10),
                            PaddingBottom = UDimNew(0, 10),
                            PaddingRight = UDimNew(0, 10),
                            PaddingLeft = UDimNew(0, 10)
                        })

                        SubItems["Avatar"] = Instances:Create("ImageLabel", {
                            Parent = SubItems["Message1"].Instance,
                            Name = "\0",
                            BorderColor3 = FromRGB(0, 0, 0),
                            AnchorPoint = Vector2New(0, 0.5),
                            Image = Avatar,
                            BackgroundTransparency = 1,
                            Position = UDim2New(0, 0, 0.5, 0),
                            Size = UDim2New(0, 30, 0, 30),
                            ZIndex = 2,
                            BorderSizePixel = 0,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })

                        Instances:Create("UICorner", {
                            Parent = SubItems["Avatar"].Instance,
                            Name = "\0",
                            CornerRadius = UDimNew(0, 4)
                        })
                    else
                        SubItems["Message1"] = Instances:Create("Frame", {
                            Parent = Items["Messages"].Instance,
                            Name = "\0",
                            BackgroundTransparency = 1,
                            Size = UDim2New(1, 0, 0, 45),
                            BorderColor3 = FromRGB(0, 0, 0),
                            BorderSizePixel = 0,
                            ZIndex = 2,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })

                        SubItems["PlayerName"] = Instances:Create("TextLabel", {
                            Parent = SubItems["Message1"].Instance,
                            Name = "\0",
                            FontFace = Library.Font,
                            TextColor3 = FromRGB(240, 240, 240),
                            BorderColor3 = FromRGB(0, 0, 0),
                            Text = Username,
                            RichText = true,
                            AnchorPoint = Vector2New(1, 0),
                            Size = UDim2New(0, 0, 0, 15),
                            ZIndex = 2,
                            TextTransparency = 0.3,
                            BackgroundTransparency = 1,
                            Position = UDim2New(1, -38, 0, 0),
                            BorderSizePixel = 0,
                            AutomaticSize = Enum.AutomaticSize.X,
                            TextSize = 14,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })  SubItems["PlayerName"]:AddToTheme({TextColor3 = "Text"})

                        SubItems["RealMessage"] = Instances:Create("Frame", {
                            Parent = SubItems["Message1"].Instance,
                            Name = "\0",
                            AnchorPoint = Vector2New(1, 0),
                            Position = UDim2New(1, -38, 0, 20),
                            BorderColor3 = FromRGB(0, 0, 0),
                            BorderSizePixel = 0,
                            ZIndex = 2,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            BackgroundColor3 = FromRGB(27, 25, 29)
                        })  SubItems["RealMessage"]:AddToTheme({BackgroundColor3 = "Background"})

                        Instances:Create("UISizeConstraint", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            MaxSize = Vector2New(370, 75)
                        })

                        Instances:Create("UICorner", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            CornerRadius = UDimNew(0, 4)
                        })

                        SubItems["MessageText"] = Instances:Create("TextLabel", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            FontFace = Library.Font,
                            TextColor3 = FromRGB(240, 240, 240),
                            BorderColor3 = FromRGB(0, 0, 0),
                            Text = Message,
                            BackgroundTransparency = 1,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            BorderSizePixel = 0,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            ZIndex = 2,
                            TextWrapped = true,
                            TextSize = 14,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })  SubItems["MessageText"]:AddToTheme({TextColor3 = "Text"})

                        Instances:Create("UIPadding", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            PaddingTop = UDimNew(0, 10),
                            PaddingBottom = UDimNew(0, 10),
                            PaddingRight = UDimNew(0, 10),
                            PaddingLeft = UDimNew(0, 10)
                        })

                        SubItems["Avatar"] = Instances:Create("ImageLabel", {
                            Parent = SubItems["Message1"].Instance,
                            Name = "\0",
                            BorderColor3 = FromRGB(0, 0, 0),
                            AnchorPoint = Vector2New(1, 0.5),
                            Image = Avatar,
                            ZIndex = 2,
                            BackgroundTransparency = 1,
                            Position = UDim2New(1, 0, 0.5, 0),
                            Size = UDim2New(0, 30, 0, 30),
                            BorderSizePixel = 0,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })

                        Instances:Create("UICorner", {
                            Parent = SubItems["Avatar"].Instance,
                            Name = "\0",
                            CornerRadius = UDimNew(0, 4)
                        })
                    end
                end
            end

            Items["SendButton"]:Connect("MouseButton1Down", function()
                if GlobalChat:GetTypedMessage() == "" then
                    return
                end
                
                OnMessagePressed()
            end)

            Items["Messages"]:Connect("ChildAdded", function()
                task.wait()
                Items["Messages"]:Tween(nil, {CanvasPosition = Vector2New(0, Items["Messages"].Instance.AbsoluteCanvasSize.Y - Items["Messages"].Instance.AbsoluteSize.Y)})
            end)

            for Index, Value in Items["GlobalChat"].Instance:GetDescendants() do 
                if Value.ClassName:find("UI") then 
                    continue 
                end

                Value.ZIndex = 2
            end

            Items["GlobalChat"].Instance.ZIndex = 2
            Items["SendIcon"].Instance.ZIndex = 3

            return GlobalChat 
        end

        Library.Pages.Section = function(self, Data)
            Data = Data or { }

            local Section = {
                Window = self.Window,
                Page = self,

                Name = Data.Name or Data.name or "Section",
                Description = Data.Description or Data.Description or "",
                Icon = Data.Icon or Data.icon or "123944728972740",
                Side = Data.Side or Data.side or 1,

                Items = { },
                IsActive = true,
                Elements = { }
            }

            local Items = { } do
                Items["Section"] = Instances:Create("Frame", {
                    Parent = Section.Page.ColumnsData[Section.Side].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    ClipsDescendants = true,
                    BorderSizePixel = 0,
                    Size = UDim2New(1, 0, 0, 45),
                    ZIndex = 2,
                    LayoutOrder = Data.LayoutOrder or Data.layoutOrder or 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = FromRGB(29, 28, 32)
                })  Items["Section"]:AddToTheme({BackgroundColor3 = "Section Background 2"})
                
                Items["Top"] = Instances:Create("Frame", {
                    Parent = Items["Section"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 0.6499999761581421,
                    Size = UDim2New(1, 0, 0, 55),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(31, 31, 36)
                })  Items["Top"]:AddToTheme({BackgroundColor3 = "Outline"})
                
                Items["TopBackground"] = Instances:Create("Frame", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    Position = UDim2New(0, 1, 0, 1),
                    Size = UDim2New(1, -2, 1, -2),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["TopBackground"]:AddToTheme({BackgroundColor3 = "Section Top"})
                
                Items["Icon"] = Instances:Create("ImageLabel", {
                    Parent = Items["TopBackground"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 21, 0, 20),
                    AnchorPoint = Vector2New(0, 0.5),
                    Image = "",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 15, 0.5, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Library:SetIcon(Items["Icon"].Instance, Section.Icon)
                
                Instances:Create("UIGradient", {
                    Parent = Items["Icon"].Instance,
                    Name = "\0",
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(131, 131, 131)), RGBSequenceKeypoint(1, FromRGB(255, 255, 255))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Items["Description"] = Instances:Create("TextLabel", {
                    Parent = Items["TopBackground"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(183, 183, 183),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Section.Description,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 50, 0, 28),
                    BorderSizePixel = 0,
                    TextTransparency = 0.4,
                    ZIndex = 2,
                    TextSize = 15,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Description"]:AddToTheme({TextColor3 = "Text"})
                
                Instances:Create("UICorner", {
                    Parent = Items["TopBackground"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })
                
                Items["Title"] = Instances:Create("TextLabel", {
                    Parent = Items["TopBackground"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(248, 248, 248),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Section.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 50, 0, 10),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 15,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Title"]:AddToTheme({TextColor3 = "Text"})
                
                Items["Toggle"] = Instances:Create("TextButton", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    Active = false,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(1, 0.5),
                    Selectable = false,
                    Position = UDim2New(1, -15, 0.5, 0),
                    Size = UDim2New(0, 26, 0, 16),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  --Items["Toggle"]:AddToTheme({BackgroundColor3 = "Accent"})
                
                Items["Circle"] = Instances:Create("Frame", {
                    Parent = Items["Toggle"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0.5),
                    Position = UDim2New(1, -4, 0.5, 0),
                    Size = UDim2New(0, 8, 0, 8),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Circle"]:AddToTheme({BackgroundColor3 = "Text"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Circle"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 99999)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Toggle"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 9)
                })
                
                Items["Gradient"] = Instances:Create("UIGradient", {
                    Parent = Items["Toggle"].Instance,
                    Name = "\0",
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                })  Items["Gradient"]:AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Instances:Create("UICorner", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })
                
                Items["Fill"] = Instances:Create("Frame", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 1, 1, -4),
                    Size = UDim2New(1, -2, 0, 4),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["Fill"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Fill"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })
                
                Items["TopFills"] = Instances:Create("Frame", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 1),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 1, 0),
                    Size = UDim2New(1, 0, 0, 3),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  
                
                Items["Right1"] = Instances:Create("Frame", {
                    Parent = Items["TopFills"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    Position = UDim2New(1, -1, 0, 0),
                    Size = UDim2New(0, 1, 0, 1),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["Right1"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Items["Right2"] = Instances:Create("Frame", {
                    Parent = Items["TopFills"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    Position = UDim2New(1, -1, 0, 1),
                    Size = UDim2New(0, 1, 0, 1),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["Right2"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Items["Right3"] = Instances:Create("Frame", {
                    Parent = Items["TopFills"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    Position = UDim2New(1, -2, 0, 1),
                    Size = UDim2New(0, 1, 0, 1),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["Right3"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Items["Left1"] = Instances:Create("Frame", {
                    Parent = Items["TopFills"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    Position = UDim2New(0, 2, 0, 0),
                    Size = UDim2New(0, 1, 0, 1),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["Left1"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Items["Left2"] = Instances:Create("Frame", {
                    Parent = Items["TopFills"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    Position = UDim2New(0, 2, 0, 1),
                    Size = UDim2New(0, 1, 0, 1),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["Left2"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Items["Left3"] = Instances:Create("Frame", {
                    Parent = Items["TopFills"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    Position = UDim2New(0, 3, 0, 1),
                    Size = UDim2New(0, 1, 0, 1),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["Left3"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Section"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })
                
                Items["Background"] = Instances:Create("Frame", {
                    Parent = Items["Section"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    Position = UDim2New(0, 1, 0, 55),
                    Size = UDim2New(1, -2, 1, -56),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(24, 22, 25)
                })  Items["Background"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Items["Content"] = Instances:Create("Frame", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 12, 0, 15),
                    Size = UDim2New(1, -24, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UIListLayout", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 5),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })                

                Items["Fade"] = Instances:Create("TextButton", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(0, 0, 10, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutoButtonColor = false,
                    Visible = false,
                    Text = "",
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(24, 22, 25)
                })  Items["Fade"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Fade"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })                

                Instances:Create("UIPadding", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    PaddingBottom = UDimNew(0, 10)
                })

                Section.Items = Items
            end

            function Section:ToggleBackground()
                Section.IsActive = not Section.IsActive

                if not Section.IsActive then 
                    Items["Fade"].Instance.Visible = true
                    Items["Fade"]:Tween(nil, {BackgroundTransparency = 0.3})
    
                    Items["Gradient"].Instance.Enabled = false
                    Items["Toggle"]:ChangeItemTheme({BackgroundColor3 = "Element"})
                    Items["Toggle"]:Tween(nil, {BackgroundColor3 = Library.Theme.Element})
                    Items["Circle"]:Tween(nil, {AnchorPoint = Vector2New(0, 0.5), Position = UDim2New(0, 4, 0.5, 0), BackgroundColor3 = Library.Theme.Text, BackgroundTransparency = 0.6})
                else
                    Items["Fade"]:Tween(nil, {BackgroundTransparency = 1})
                    task.spawn(function() 
                        task.wait(Library.Tween.Time)
                        Items["Fade"].Instance.Visible = false
                    end)

                    Items["Gradient"].Instance.Enabled = true
                    Items["Toggle"]:ChangeItemTheme({BackgroundColor3 = "Text"})
                    Items["Toggle"]:Tween(nil, {BackgroundColor3 = Library.Theme.Text})
                    Items["Circle"]:Tween(nil, {AnchorPoint = Vector2New(1, 0.5), Position = UDim2New(1, -4, 0.5, 0), BackgroundColor3 = Library.Theme.Text, BackgroundTransparency = 0})
                end
            end

            Library:Connect(Items["Content"].Instance.Changed, function(Property)
                if Property == "AbsoluteSize" then
                    Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Items["Content"].Instance.AbsoluteSize.Y + 10)
                end
            end)

            function Section:TweenElements(Bool, Debounce)
                for Index, Value in Section.Elements do
                    Value:RefreshPosition(Bool)
                end
            end

            Items["Toggle"]:Connect("Activated", function()
                Section:ToggleBackground()
            end)

            if Data.SubTab then
                local tab = Data.SubTab
                table.insert(tab.Sections, Section)
                Section.Items.Section.Instance.Visible = Section.Page.ActiveSubTab == tab
                Section.Page.Sections[Section] = Section
            else
                Section.Page.Sections[Section.Name] = Section
            end

            return setmetatable(Section, Library.Sections)
        end

        Library.Sections.Toggle = function(self, Data)
            Data = Data or { }
            
            local Toggle = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Toggle",
                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Default = Data.Default or Data.default or false,
                Callback = Data.Callback or Data.callback or function() end,

                Value = false
            }

            local Items = { } do 
                Items["Toggle"] = Instances:Create("TextButton", {
                    Parent = Toggle.Section.Items["Content"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(1, 0, 0, IsMobile and 40 or 18),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["Indicator"] = Instances:Create("Frame", {
                    Parent = Items["Toggle"].Instance,
                    Name = "\0",
                    Size = UDim2New(0, 18, 0, 18),
                    AnchorPoint = Vector2New(0, 0.5),
                    Position = UDim2New(0, 0, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(124, 163, 255)
                })  Items["Indicator"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Indicator"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 3)
                })
                
                Items["Accent"] = Instances:Create("Frame", {
                    Parent = Items["Indicator"].Instance,
                    Name = "\0",
                    Size = UDim2New(0, 0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Position = UDim2New(0.5, 0, 0.5, 0)
                })  --Items["Accent"]:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UICorner", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 3)
                })

                Items["CheckImage"] = Instances:Create("ImageLabel", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 0, 0, 0),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Image = "rbxassetid://121760666525660",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    ImageTransparency = 1,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["CheckImage"]:AddToTheme({ImageColor3 = "Text"})
                
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Toggle"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = Toggle.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    Position = UDim2New(0, 24, 0, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Items["Gradient"] = Instances:Create("UIGradient", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    Enabled = true,
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                })  Items["Gradient"]:AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                Items["Toggle"]:OnHover(function()
                    if IsMobile then return end
                    Items["Indicator"]:Tween(TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(0, 21, 0, 21), Position = UDim2New(0, -3, 0.5, 0)})
                end)

                Items["Toggle"]:OnHoverLeave(function()
                    if IsMobile then return end
                    Items["Indicator"]:Tween(TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(0, 18, 0, 18), Position = UDim2New(0, 0, 0.5, 0)})
                end)
            end

            Items["Indicator"].Instance.Position = UDim2New(0, 60, 0.5, 0)
            Items["Text"].Instance.Position = UDim2New(0, 84, 0, 0)

            --Toggle.Section.Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Toggle.Section.Items["Content"].Instance.AbsoluteSize.X - 180)

            function Toggle:Get()
                return Toggle.Value 
            end

            function Toggle:Set(Value, SkipCallback)
                Toggle.Value = Value 
                Library.Flags[Toggle.Flag] = Value 

                if Toggle.Value then 
                    Items["Accent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {BackgroundTransparency = 0, Size = UDim2New(1, 0, 1, 0)})
                    Items["CheckImage"]:Tween(nil, {ImageTransparency = 0, Size = UDim2New(0, 10, 0, 9)})
                else
                    Items["Accent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.05, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {BackgroundTransparency = 1, Size = UDim2New(0, 0, 0, 0)})
                    Items["CheckImage"]:Tween(nil, {ImageTransparency = 1, Size = UDim2New(0, 0, 0, 0)})
                end

                if Toggle.Callback and not SkipCallback then 
                    Library:SafeCall(Toggle.Callback, Toggle.Value)
                end

                Library._NotifyKeybindFlagListeners(Toggle.Flag)
            end

            local SettingsItem = { }

            function Toggle:Settings(Size)
                local Settings = {
                    IsOpen = false,
                    Window = Toggle.Window,
                    Name = "",
                    Items = { },
                    IsSettings = true,
                    Elements = { } 
                }
                Toggle.Settings = Settings

                SettingsItem = { } do 
                    SettingsItem["Settings"] = Instances:Create("Frame", {
                        Parent = Library.UnusedHolder.Instance,
                        Name = "\0",
                        Visible = false,
                        BorderColor3 = FromRGB(0, 0, 0),
                        AnchorPoint = Vector2New(0.5, 0.5),
                        BorderSizePixel = 0,
                        Position = UDim2New(0.8949604630470276, 0, 0.2945185601711273, 0),
                        Size = UDim2New(0, 245, 0, 159),
                        ZIndex = 2,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        BackgroundColor3 = FromRGB(21, 21, 24)
                    })  SettingsItem["Settings"]:AddToTheme({BackgroundColor3 = "Background"})

                    Instances:Create("UICorner", {
                        Parent = SettingsItem["Settings"].Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 6)
                    })                    

                    SettingsItem["SettingsIcon"] = Instances:Create("ImageButton", {
                        Parent = Items["Text"].Instance,
                        AutoButtonColor = false,
                        Name = "\0",
                        ImageColor3 = FromRGB(141, 141, 150),
                        BorderColor3 = FromRGB(0, 0, 0),
                        Size = UDim2FromOffset(IsMobile and 30 or 14, IsMobile and 30 or 14),
                        AnchorPoint = Vector2New(0, 0.5),
                        Image = "rbxassetid://101500482366184",
                        BackgroundTransparency = 1,
                        Position = UDim2New(1, 6, 0.5, 1),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })  Items["SettingsIcon"] = SettingsItem["SettingsIcon"]

                    SettingsItem["Content"] = Instances:Create("ScrollingFrame", {
                        Parent = SettingsItem["Settings"].Instance,
                        Name = "\0",
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        Selectable = false,
                        Size = UDim2New(1, -8, 1, -46),
                        Position = UDim2New(0, 4, 0, 4),
                        ScrollBarThickness = 2,
                        BackgroundColor3 = FromRGB(255, 255, 255),
                        BorderColor3 = FromRGB(0, 0, 0),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        CanvasSize = UDim2New(0, 0, 0, 0)
                    })  SettingsItem["Content"]:AddToTheme({ScrollBarImageColor3 = "Accent"})
                    
                    Instances:Create("UIListLayout", {
                        Parent = SettingsItem["Content"].Instance,
                        Name = "\0",
                        Padding = UDimNew(0, 4),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })
                    
                    Instances:Create("UIPadding", {
                        Parent = SettingsItem["Content"].Instance,
                        Name = "\0",
                        PaddingTop = UDimNew(0, 4),
                        PaddingBottom = UDimNew(0, 4),
                        PaddingRight = UDimNew(0, 4),
                        PaddingLeft = UDimNew(0, 4)
                    })

                    SettingsItem["Button"] = Instances:Create("TextButton", {
                        Parent = SettingsItem["Settings"].Instance,
                        Name = "\0",
                        FontFace = Library.Font,
                        TextColor3 = FromRGB(0, 0, 0),
                        BorderColor3 = FromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        BorderSizePixel = 0,
                        Size = UDim2New(1, -16, 0, 32),
                        ZIndex = 2,
                        AnchorPoint = Vector2New(0, 1),
                        Position = UDim2New(0, 8, 1, -8),
                        TextSize = 14,
                        BackgroundColor3 = FromRGB(27, 26, 29)
                    })  SettingsItem["Button"]:AddToTheme({BackgroundColor3 = "Element"})
    
                    SettingsItem["Accent"] = Instances:Create("Frame", {
                        Parent = SettingsItem["Button"].Instance,
                        Name = "\0",
                        Size = UDim2New(0, 0, 0, 0),
                        BorderColor3 = FromRGB(0, 0, 0),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        BackgroundColor3 = FromRGB(255, 255, 255),
                        AnchorPoint = Vector2New(0.5, 0.5),
                        Position = UDim2New(0.5, 0, 0.5, 0)
                    })  --SettingsItem["Accent"]:AddToTheme({BackgroundColor3 = "Accent"})
    
                    SettingsItem["Gradient"] = Instances:Create("UIGradient", {
                        Parent = SettingsItem["Accent"].Instance,
                        Name = "\0",
                        Enabled = true,
                        Rotation = -115,
                        Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                    })  SettingsItem["Gradient"]:AddToTheme({Color = function()
                        return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                    end})
    
                    Instances:Create("UICorner", {
                        Parent = SettingsItem["Accent"].Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 4)
                    })
                    
                    Instances:Create("UICorner", {
                        Parent = SettingsItem["Button"].Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 4)
                    })
                    
                    SettingsItem["Text"] = Instances:Create("TextLabel", {
                        Parent = SettingsItem["Button"].Instance,
                        Name = "\0",
                        FontFace = Library.Font,
                        TextColor3 = FromRGB(240, 240, 240),
                        TextTransparency = 0.30000001192092896,
                        Text = "Close",
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2New(0, 0, 0, 15),
                        AnchorPoint = Vector2New(0.5, 0.5),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Position = UDim2New(0.5, 0, 0.5, 0),
                        BorderColor3 = FromRGB(0, 0, 0),
                        ZIndex = 2,
                        TextSize = 14,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })  SettingsItem["Text"]:AddToTheme({TextColor3 = "Text"})   

                    SettingsItem["Button"]:OnHover(function()
                        SettingsItem["Accent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(1, 0, 1, 0), BackgroundTransparency = 0})
                    end)
    
                    SettingsItem["Button"]:OnHoverLeave(function()
                        SettingsItem["Accent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(0, 0, 0, 0), BackgroundTransparency = 1})
                    end)
                end

                local RenderStepped 
                local Debounce = false

                function Settings:SetOpen(Bool)
                    if Debounce then 
                        return
                    end
    
                    Settings.IsOpen = Bool
    
                    Debounce = true 
    
                    if Settings.IsOpen then 
                        task.spawn(function()
                            for Index, Value in Settings.Elements do
                                Value:RefreshPosition(true)
                                task.wait(0.03)
                            end
                        end)

                        SettingsItem["Settings"].Instance.Visible = true
                        SettingsItem["Settings"].Instance.Parent = Library.Holder.Instance
                        
                        RenderStepped = Library:Connect(RunService.RenderStepped, function()
                            local panel = SettingsItem["Settings"].Instance
                            if IsMobile then
                                local bounds = Library.Holder.Instance.AbsoluteSize
                                panel.Size = UDim2FromOffset(math.min(245, math.max(1, bounds.X - 12)),
                                    math.min(Size, math.max(1, bounds.Y - 12)))
                                Library:PositionPopup(panel, SettingsItem["SettingsIcon"].Instance)
                                return
                            end
                            SettingsItem["Settings"].Instance.Position = UDim2New(
                                0, Items["Toggle"].Instance.AbsolutePosition.X + Items["Toggle"].Instance.AbsoluteSize.X / 1.9 + 15, 
                                0, Items["Toggle"].Instance.AbsolutePosition.Y + Items["Toggle"].Instance.AbsoluteSize.Y + Size / 1.9)
                            SettingsItem["Settings"].Instance.Size = UDim2New(0, 245, 0, Size)
                        end)
    
                        for Index, Value in Library.OpenFrames do 
                            if Value ~= Settings then 
                                Value:SetOpen(false)
                            end
                        end
    
                        Library.OpenFrames[Settings] = Settings 
                    else
                        for Index, Value in Settings.Elements do
                            Value:RefreshPosition(false)
                        end

                        if Library.OpenFrames[Settings] then 
                            Library.OpenFrames[Settings] = nil
                        end
    
                        if RenderStepped then 
                            Library:Disconnect(RenderStepped.Name)
                            RenderStepped = nil
                        end
                    end
    
                    local Descendants = SettingsItem["Settings"].Instance:GetDescendants()
                    TableInsert(Descendants, SettingsItem["Settings"].Instance)
    
                    local NewTween
    
                    for Index, Value in Descendants do 
                        local TransparencyProperty = Tween:GetProperty(Value)
    
                        if not TransparencyProperty then
                            continue 
                        end
    
                        if not Value.ClassName:find("UI") then 
                            Value.ZIndex = Settings.IsOpen and 7 or 1
                        end
    
                        if type(TransparencyProperty) == "table" then 
                            for _, Property in TransparencyProperty do 
                                NewTween = Tween:FadeItem(Value, Property, Bool, Library.FadeSpeed)
                            end
                        else
                            NewTween = Tween:FadeItem(Value, TransparencyProperty, Bool, Library.FadeSpeed)
                        end
                    end
                    
                    NewTween.Tween.Completed:Once(function()
                        if not Library or Library._unloaded then return end
                        Debounce = false 
                        SettingsItem["Settings"].Instance.Visible = Settings.IsOpen
                        task.wait(0.2)
                        if not Library or Library._unloaded then return end
                        SettingsItem["Settings"].Instance.Parent = not Settings.IsOpen and Library.UnusedHolder.Instance or Library.Holder.Instance
                    end)
                end

                SettingsItem["Button"]:Connect("Activated", function()
                    Settings:SetOpen(false)
                end)

                SettingsItem["SettingsIcon"]:Connect("Activated", function()
                    Settings:SetOpen(not Settings.IsOpen)
                end)

                Library:Connect(UserInputService.InputBegan, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then 
                        if Library:IsPointOverFrame(SettingsItem["Settings"], Input.Position)
                            or Library:IsPointOverFrame(SettingsItem["SettingsIcon"], Input.Position) then
                            return 
                        end

                        Settings:SetOpen(false)
                    end
                end)

                Settings.Items = SettingsItem
                Settings.Window = Toggle.Window
                Settings.Page = Toggle.Page

                setmetatable(Settings, Library.Sections)
                return Settings
            end

            function Toggle:SetVisibility(Bool)
                Items["Toggle"].Instance.Visible = Bool 
            end

            function Toggle:Colorpicker(Data)
                Data = Data or { }
                local pickerName = Data.Name or Data.name
                if pickerName and Toggle._searchLabel then
                    Toggle._searchLabel = Toggle._searchLabel .. " " .. StringLower(tostring(pickerName))
                end

                local Colorpicker = {
                    Window = Toggle.Window,
                    Page = Toggle.Page,
                    Section = Toggle.Section,

                    Flag = Data.Flag or Data.flag or Library:NextFlag(),
                    Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255),
                    Callback = Data.Callback or Data.callback or function() end,
                    Alpha = Data.Alpha or Data.alpha or false
                }

                if not Items["SubElements"] then
                    Items["SubElements"] = Instances:Create("Frame", {
                        Parent = Toggle.Section.Items["Content"].Instance,
                        Name = "\0",
                        Size = UDim2New(1, 0, 0, 26),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                    })
                end

                local NewColorpicker, ColorpickerItems = Library:CreateColorpicker({
                    Parent = Items["SubElements"],
                    Parent2 = Items["Toggle"],
                    Page = Colorpicker.Page,
                    Section = Colorpicker.Section,
                    Flag = Colorpicker.Flag,
                    Default = Colorpicker.Default,
                    Callback = Colorpicker.Callback,
                    Alpha = Colorpicker.Alpha
                })

                return NewColorpicker
            end

            function Toggle:Keybind(Data)
                Data = Data or { }

                local Keybind = {
                    Window = Toggle.Window,
                    Page = Toggle.Page,
                    Section = Toggle.Section,

                    Flag = Data.Flag or Data.flag or Library:NextFlag(),
                    Default = Data.Default or Data.default or Enum.KeyCode.E,
                    Callback = Data.Callback or Data.callback or function() end,
                    Mode = Data.Mode or Data.mode or "Toggle"
                }

                if not Items["SubElements"] then
                    Items["SubElements"] = Instances:Create("Frame", {
                        Parent = Toggle.Section.Items["Content"].Instance,
                        Name = "\0",
                        Size = UDim2New(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                    })
                end

                local NewKeybind = Library:CreateKeybind({
                    Parent = Items["SubElements"],
                    Window = Keybind.Window,
                    Page = Keybind.Page,
                    Flag = Keybind.Flag,
                    Default = Keybind.Default,
                    Mode = Keybind.Mode,
                    Callback = Keybind.Callback,
                    syncFlag = Toggle.Flag,
                })

                if NewKeybind then
                    NewKeybind.Section = Toggle.Section
                    Library:MarkSearch(NewKeybind, NewKeybind._searchInst, nil, false)
                end

                return NewKeybind
            end

            function Toggle:RefreshPosition(Bool)
                if IsMobile then
                    local label = Items["Text"].Instance
                    label.AutomaticSize = Enum.AutomaticSize.None
                    label.Size = UDim2New(1, -60, 1, 0)
                    label.TextWrapped = true
                    label.Position = UDim2FromOffset(24, 0)
                    Items["Indicator"].Instance.Position = UDim2New(0, 0, 0.5, 0)
                    return
                end
                if Bool then 
                    Items["Indicator"]:Tween(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0.5, 0)})
                    Items["Text"]:Tween(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 24, 0, 0)})
                else
                    Items["Indicator"].Instance.Position = UDim2New(0, 60, 0.5, 0)
                    Items["Text"].Instance.Position = UDim2New(0, 84, 0, 0)
                end 
            end

            Items["Toggle"]:Connect("Activated", function(input)
                if input and Items["SettingsIcon"]
                    and Library:IsPointOverFrame(Items["SettingsIcon"], input.Position) then return end
                Toggle:Set(not Toggle.Value)
            end)

            Toggle:Set(Toggle.Default, true)

            Library.SetFlags[Toggle.Flag] = function(Value)
                Toggle:Set(Value)
            end

            if Data.Tooltip or Data.tooltip then
                Library:AttachTooltip(Items["Toggle"].Instance, Data.Tooltip or Data.tooltip)
            end

            Toggle.Section.Elements[#Toggle.Section.Elements+1] = Toggle
            Library:MarkSearch(Toggle, Items["Toggle"].Instance, Toggle.Name)

            return Toggle 
        end

        Library.Sections.Button = function(self, Data)
            Data = Data or { }

            local Button = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Button",
                Icon = Data.Icon or Data.icon or nil,
                Callback = Data.Callback or Data.callback or function() end
            }

            local Items = { } do 
                Items["Button"] = Instances:Create("TextButton", {
                    Parent = Button.Section.Items["Content"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    Size = UDim2New(1, 0, 0, IsMobile and 44 or 32),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["Button"]:AddToTheme({BackgroundColor3 = "Element"})

                Items["Accent"] = Instances:Create("Frame", {
                    Parent = Items["Button"].Instance,
                    Name = "\0",
                    Size = UDim2New(0, 0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = FromRGB(255, 255, 255),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Position = UDim2New(0.5, 0, 0.5, 0)
                })  --Items["Accent"]:AddToTheme({BackgroundColor3 = "Accent"})

                Items["Gradient"] = Instances:Create("UIGradient", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    Enabled = true,
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                })  Items["Gradient"]:AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                Instances:Create("UICorner", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Button"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })
                
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Button"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = Button.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})          
                
                if Button.Icon then 
                    Items["Icon"] = Instances:Create("ImageLabel", {
                        Parent = Items["Text"].Instance,
                        Name = "\0",
                        ImageColor3 = FromRGB(240, 240, 240),
                        ImageTransparency = 0.30000001192092896,
                        BorderColor3 = FromRGB(0, 0, 0),
                        Size = UDim2New(0, 18, 0, 18),
                        AnchorPoint = Vector2New(1, 0.5),
                        Image = "rbxassetid://"..Button.Icon,
                        BackgroundTransparency = 1,
                        Position = UDim2New(0, -8, 0.5, 0),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })  Items["Icon"]:AddToTheme({ImageColor3 = "Text"})
                end                    

                Items["Button"]:OnHover(function()
                    Items["Accent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(1, 0, 1, 0), BackgroundTransparency = 0})
                end)

                Items["Button"]:OnHoverLeave(function()
                    Items["Accent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(0, 0, 0, 0), BackgroundTransparency = 1})
                end)
            end 

            --Button.Section.Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Button.Section.Items["Content"].Instance.AbsoluteSize.X - 180)

            function Button:SetVisibility(Bool)
                Items["Button"].Instance.Visible = Bool
            end

            function Button:Press()
                Items["Button"]:ChangeItemTheme({BackgroundColor3 = "Accent"})
                Items["Button"]:Tween(nil, {BackgroundColor3 = Library.Theme.Accent})

                Items["Text"]:Tween(nil, {TextColor3 = FromRGB(0, 0, 0), TextTransparency = 0})

                if Button.Icon then 
                    Items["Icon"]:Tween(nil, {ImageColor3 = FromRGB(0, 0, 0), ImageTransparency = 0})
                end

                task.wait(0.2)

                Library:SafeCall(Button.Callback)
                Items["Button"]:ChangeItemTheme({BackgroundColor3 = "Element"})
                Items["Button"]:Tween(nil, {BackgroundColor3 = Library.Theme.Element})

                Items["Text"]:Tween(nil, {TextColor3 = Library.Theme.Text, TextTransparency = 0.3})

                if Button.Icon then 
                    Items["Icon"]:Tween(nil, {ImageColor3 = Library.Theme.Text, ImageTransparency = 0.3})
                end
            end

            Items["Button"]:Connect("Activated", function()
                Button:Press()
            end)

            if Data.Tooltip or Data.tooltip then
                Library:AttachTooltip(Items["Button"].Instance, Data.Tooltip or Data.tooltip)
            end

            Library:MarkSearch(Button, Items["Button"].Instance, Button.Name)

            return Button
        end

        Library.Sections.Slider = function(self, Data)
            Data = Data or { }

            local Slider = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Slider",
                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Min = Data.Min or Data.min or 0,
                Default = Data.Default or Data.default or 0,
                Max = Data.Max or Data.max or 100,
                Suffix = Data.Suffix or Data.suffix or "",
                Decimals = Data.Decimals or Data.decimals or 1,
                Callback = Data.Callback or Data.callback or function() end,

                Value = 0,
                Sliding = false
            }

            local Items = { } do 
                Items["Slider"] = Instances:Create("Frame", {
                    Parent = Slider.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, IsMobile and 50 or 35),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
 
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Slider"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = Slider.Name,
                    TextWrapped = true,
                    Size = UDim2New(IsMobile and 1 or 0, IsMobile and -90 or 0, 0, 0),
                    AutomaticSize = IsMobile and Enum.AutomaticSize.Y or Enum.AutomaticSize.X,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Items["RealSlider"] = Instances:Create("TextButton", {
                    Parent = Items["Slider"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(0, 1),
                    BorderSizePixel = 0,
                    Position = UDim2New(0, 20, 1, -3),
                    Size = UDim2New(1, -40, 0, 7),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["RealSlider"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["RealSlider"].Instance,
                    Name = "\0"
                })

                Items["Accent"] = Instances:Create("Frame", {
                    Parent = Items["RealSlider"].Instance,
                    Name = "\0",
                    Size = UDim2New(0.5, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme.Accent
                })  Items["Accent"]:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UICorner", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0"
                })

                Items["Icon"] = Instances:Create("ImageLabel", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 16, 0, 12),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Image = "rbxassetid://117786983271442",
                    ImageColor3 = Library.Theme.Accent,
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, 5, 0.5, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Icon"]:AddToTheme({ImageColor3 = "Accent"})

                Instances:Create("UIGradient", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    Rotation = -102,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(170, 170, 170))}
                })

                Items["Plus"] = Instances:Create("TextButton", {
                    Parent = Items["RealSlider"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = "+",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(0, 0.5),
                    Size = UDim2New(0, 20, 0, 20),
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, 0, 0.5, -3),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Plus"]:AddToTheme({TextColor3 = "Text"})

                Items["Minus"] = Instances:Create("TextButton", {
                    Parent = Items["RealSlider"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = "-",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(1, 0.5),
                    Size = UDim2New(0, 20, 0, 20),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, -2, 0.5, -2),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Minus"]:AddToTheme({TextColor3 = "Text"})

                Items["Value"] = Instances:Create("TextBox", {
                    Parent = Items["Slider"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = "50%",
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 52, 0, 15),
                    AnchorPoint = Vector2New(1, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, 0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = 14,
                    ClearTextOnFocus = false,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Value"]:AddToTheme({TextColor3 = "Text"})

                Items["RealSlider"]:OnHover(function()
                    Items["Icon"]:Tween(TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(0, 18, 0, 14)})
                end)

                Items["RealSlider"]:OnHoverLeave(function()
                    Items["Icon"]:Tween(TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(0, 16, 0, 12)})
                end)
            end

            --Slider.Section.Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Slider.Section.Items["Content"].Instance.AbsoluteSize.X - 180)

            --Items["Value"].Instance.TextTransparency = 1
            if IsMobile then
                Items["RealSlider"].Instance.Position = UDim2New(0, 20, 1, -6)
                Items["Text"].Instance.Position = UDim2New(0, 0, 0, 0)
            else
                Items["RealSlider"].Instance.Position = UDim2New(0, 80, 1, -3)
                Items["Text"].Instance.Position = UDim2New(0, 80, 0, 0)
            end

            function Slider:Get()
                return Slider.Value 
            end

            function Slider:SetVisibility(Bool)
                Items["Slider"].Instance.Visible = Bool
            end

            function Slider:RefreshPosition(Bool)
                if IsMobile then
                    Items["RealSlider"].Instance.Position = UDim2New(0, 20, 1, -6)
                    Items["Text"].Instance.Position = UDim2New(0, 0, 0, 0)
                    return
                end
                if Bool then 
                    Items["RealSlider"]:Tween(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 20, 1, -3)})
                    Items["Text"]:Tween(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 0)})
                else
                    Items["RealSlider"].Instance.Position = UDim2New(0, 80, 1, -3)
                    Items["Text"].Instance.Position = UDim2New(0, 80, 0, 0)
                end
            end

            function Slider:Set(Value, SkipCallback)
                Slider.Value = Library:Round(MathClamp(Value, Slider.Min, Slider.Max), Slider.Decimals)
                Library.Flags[Slider.Flag] = Slider.Value

                local range = Slider.Max - Slider.Min
                local fill = range > 0 and (Slider.Value - Slider.Min) / range or 0
                Items["Accent"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2New(fill, 0, 1, 0)})
                Items["Value"].Instance.Text = StringFormat("%s%s", Slider.Value, Slider.Suffix)

                if Slider.Value >= Slider.Max then 
                    Items["Icon"].Instance.Position = UDim2New(1, -5, 0.5, 0)
                else
                    Items["Icon"].Instance.Position = UDim2New(1, 5, 0.5, 0)
                end

                if Slider.Callback and not SkipCallback then 
                    Library:SafeCall(Slider.Callback, Slider.Value)
                end
            end

            Items["Plus"]:Connect("Activated", function()
                Slider:Set(Slider.Value + Slider.Decimals)
            end)

            Items["Minus"]:Connect("Activated", function()
                Slider:Set(Slider.Value - Slider.Decimals)
            end)

            Items["Value"]:Connect("FocusLost", function()
                local raw = Items["Value"].Instance.Text
                local n = tonumber((raw:gsub("[^%d%.%-]", "")))
                if n then
                    Slider:Set(n)
                else
                    Items["Value"].Instance.Text = StringFormat("%s%s", Slider.Value, Slider.Suffix)
                end
            end)

            local slidingInput
            local function updateSlider(input)
                local bar = Items["RealSlider"].Instance
                if bar.AbsoluteSize.X <= 0 then return end
                local fraction = MathClamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
                Slider:Set(Slider.Min + (Slider.Max - Slider.Min) * fraction)
            end
            Items["RealSlider"]:Connect("InputBegan", function(input)
                if slidingInput or (input.UserInputType ~= Enum.UserInputType.MouseButton1
                    and input.UserInputType ~= Enum.UserInputType.Touch) then return end
                slidingInput = input
                updateSlider(input)
            end)
            Library:Connect(UserInputService.InputChanged, function(input)
                if not slidingInput then return end
                if input == slidingInput or (slidingInput.UserInputType == Enum.UserInputType.MouseButton1
                    and input.UserInputType == Enum.UserInputType.MouseMovement) then updateSlider(input) end
            end)
            Library:Connect(UserInputService.InputEnded, function(input)
                if input == slidingInput then slidingInput = nil end
            end)
            Library:Connect(UserInputService.WindowFocusReleased, function() slidingInput = nil end)

            if Slider.Default then
                Slider:Set(Slider.Default, true)
            end

            Library.SetFlags[Slider.Flag] = function(Value)
                Slider:Set(Value)
            end

            if Data.Tooltip or Data.tooltip then
                Library:AttachTooltip(Items["Slider"].Instance, Data.Tooltip or Data.tooltip)
            end

            Slider.Section.Elements[#Slider.Section.Elements+1] = Slider
            Library:MarkSearch(Slider, Items["Slider"].Instance, Slider.Name)
            return Slider 
        end

        Library.Sections.Dropdown = function(self, Data)
            Data = Data or { }

            local Dropdown = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Dropdown",
                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Items = Data.Items or Data.items or { "One", "Two", "Three" },
                Default = Data.Default or Data.default or nil,
                Callback = Data.Callback or Data.callback or function() end,
                Size = Data.Size or Data.size or 125,
                OptionHolderSize = Data.OptionHolderSize or Data.optionholder or 125,
                Multi = Data.Multi or Data.multi or false,

                Value = { },
                Options = { },
                OptionsWithIndexes = { },
                IsOpen = false,
                SearchEnabled = Data.Search == true or Data.search == true,
                FilterRows = { }
            }

            local Items = { } do 
                Items["Dropdown"] = Instances:Create("Frame", {
                    Parent = Dropdown.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, IsMobile and 62 or 25),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Dropdown"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = Dropdown.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    AnchorPoint = Vector2New(0, 0.5),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})
                
                Items["RealDropdown"] = Instances:Create("TextButton", {
                    Parent = Items["Dropdown"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    Size = UDim2New(0, Dropdown.Size or 125, 0, 25),
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(1, 0),
                    Position = UDim2New(1, 0, 0, 0),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["RealDropdown"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["RealDropdown"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 6)
                })
                
                Items["Value"] = Instances:Create("TextLabel", {
                    Parent = Items["RealDropdown"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = "-",
                    Size = UDim2New(1, -40, 0, 15),
                    AnchorPoint = Vector2New(0, 0.5),
                    BorderSizePixel = 0,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 10, 0.5, -1),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Value"]:AddToTheme({TextColor3 = "Text"})
                
                Items["Liner"] = Instances:Create("Frame", {
                    Parent = Items["RealDropdown"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    Position = UDim2New(1, -25, 0, 0),
                    Size = UDim2New(0, 2, 1, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(34, 32, 36)
                })  Items["Liner"]:AddToTheme({BackgroundColor3 = "Outline"})
                
                Items["ArrowIcon"] = Instances:Create("ImageLabel", {
                    Parent = Items["RealDropdown"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(141, 141, 150),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 16, 0, 8),
                    AnchorPoint = Vector2New(1, 0.5),
                    Image = "rbxassetid://123317177279443",
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, -5, 0.5, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Gradient"] = Instances:Create("UIGradient", {
                    Parent = Items["ArrowIcon"].Instance,
                    Name = "\0",
                    Enabled = false,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(131, 131, 131)), RGBSequenceKeypoint(1, FromRGB(255, 255, 255))}
                })  Items["Gradient"]:AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                Items["OptionHolder"] = Instances:Create("TextButton", {
                    Parent = Library.UnusedHolder.Instance,
                    Text = "",
                    AutoButtonColor = false,
                    Name = "\0",
                    Visible = false,
                    Position = UDim2New(0, 897, 0, 101),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 159, 0, 87),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 25, 29)
                })  Items["OptionHolder"]:AddToTheme({BackgroundColor3 = "Background"})
                 
                Instances:Create("UIStroke", {
                    Parent = Items["OptionHolder"].Instance,
                    Name = "\0",
                    Color = FromRGB(35, 33, 38),
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = "Outline"})
                
                Instances:Create("UICorner", {
                    Parent = Items["OptionHolder"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })
                
                Items["Holder"] = Instances:Create("ScrollingFrame", {
                    Parent = Items["OptionHolder"].Instance,
                    Name = "\0",
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = 2,
                    Size = UDim2New(1, -16, 1, -16),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 8, 0, 8),
                    BackgroundColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    CanvasSize = UDim2New(0, 0, 0, 0)
                })  Items["Holder"]:AddToTheme({ScrollBarImageColor3 = "Accent"})
                
                Instances:Create("UIListLayout", {
                    Parent = Items["Holder"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 4),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                if Dropdown.SearchEnabled then
                    Items["SearchField"] = Instances:Create("TextBox", {
                        Parent = Items["OptionHolder"].Instance,
                        Name = "\0",
                        FontFace = Library.Fonts.Light,
                        TextColor3 = FromRGB(220, 220, 230),
                        PlaceholderText = "Search..",
                        PlaceholderColor3 = FromRGB(120, 118, 130),
                        Text = "",
                        Size = UDim2New(1, -16, 0, 26),
                        Position = UDim2New(0, 8, 0, 8),
                        BackgroundTransparency = 0.25,
                        ZIndex = 6,
                        TextSize = 13,
                        ClearTextOnFocus = false,
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(22, 21, 26)
                    })
                    Instances:Create("UICorner", {
                        Parent = Items["SearchField"].Instance,
                        CornerRadius = UDimNew(0, 5)
                    })
                    Items["SearchField"]:AddToTheme({BackgroundColor3 = "Element", TextColor3 = "Text"})
                    Items["Holder"].Instance.Position = UDim2New(0, 8, 0, 40)
                    Items["Holder"].Instance.Size = UDim2New(1, -16, 1, -48)
                end

                if Dropdown.Multi then
                    local bulkH = IsMobile and 30 or 24
                    local bulkY = Dropdown.SearchEnabled and 40 or 6
                    Items["Bulk"] = Instances:Create("Frame", {
                        Parent = Items["OptionHolder"].Instance,
                        Name = "\0",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Position = UDim2New(0, 8, 0, bulkY),
                        Size = UDim2New(1, -16, 0, bulkH),
                        ZIndex = 3,
                        Active = false,
                    })

                    local function bulkButton(label, anchor, position)
                        local btn = Instances:Create("TextButton", {
                            Parent = Items["Bulk"].Instance,
                            Name = "\0",
                            AutoButtonColor = false,
                            Text = label,
                            FontFace = Library.Font,
                            TextSize = IsMobile and 13 or 11,
                            TextColor3 = FromRGB(240, 240, 240),
                            TextTransparency = 0.12,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            BackgroundColor3 = FromRGB(27, 26, 29),
                            BorderSizePixel = 0,
                            AnchorPoint = anchor,
                            Position = position,
                            Size = UDim2New(0.5, -3, 1, 0),
                            ZIndex = 3,
                        })
                        btn:AddToTheme({BackgroundColor3 = "Element", TextColor3 = "Text"})
                        Instances:Create("UICorner", {
                            Parent = btn.Instance,
                            Name = "\0",
                            CornerRadius = UDimNew(0, 4),
                        })
                        Instances:Create("UIStroke", {
                            Parent = btn.Instance,
                            Name = "\0",
                            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                            Thickness = 1,
                            Transparency = 0.4,
                            Color = FromRGB(35, 33, 38),
                        }):AddToTheme({Color = "Outline"})
                        return btn
                    end

                    Items["SelectAll"] = bulkButton("Select All", Vector2New(0, 0), UDim2New(0, 0, 0, 0))
                    Items["SelectNone"] = bulkButton("Select Nothing", Vector2New(1, 0), UDim2New(1, 0, 0, 0))

                    local holderY = bulkY + bulkH + 4
                    Items["Holder"].Instance.Position = UDim2New(0, 8, 0, holderY)
                    Items["Holder"].Instance.Size = UDim2New(1, -16, 1, -(holderY + 8))
                end
            end

            --ropdown.Section.Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Dropdown.Section.Items["Content"].Instance.AbsoluteSize.X - 180)

            Items["Text"].Instance.Position = UDim2New(0, 30, 0.5, 0)
            Items["RealDropdown"].Instance.Position = UDim2New(1, 30, 0, 0)

            function Dropdown:Get()
                return Dropdown.Value
            end

            function Dropdown:SetVisibility(Bool)
                Items["Dropdown"].Instance.Visible = Bool
            end

            function Dropdown:RefreshPosition(Bool)
                if IsMobile then
                    local label = Items["Text"].Instance
                    label.AnchorPoint = Vector2New(0, 0)
                    label.AutomaticSize = Enum.AutomaticSize.None
                    label.Size = UDim2New(1, 0, 0, 20)
                    label.TextTruncate = Enum.TextTruncate.AtEnd
                    label.TextXAlignment = Enum.TextXAlignment.Left
                    label.Position = UDim2FromOffset(0, 0)
                    Items["RealDropdown"].Instance.Size = UDim2New(1, 0, 0, 38)
                    Items["RealDropdown"].Instance.Position = UDim2New(1, 0, 0, 22)
                    return
                end
                if Bool then
                    Items["Text"]:Tween(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0.5, 0)})
                    Items["RealDropdown"]:Tween(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(1, 0, 0, 0)})
                else
                    Items["Text"].Instance.Position = UDim2New(0, 30, 0.5, 0)
                    Items["RealDropdown"].Instance.Position = UDim2New(1, 30, 0, 0)
                end
            end

            Items["RealDropdown"]:OnHover(function()
                if Dropdown.IsOpen then
                    return 
                end

                Items["ArrowIcon"]:Tween(nil, {ImageColor3 = FromRGB(255, 255, 255)})
                Items["Gradient"].Instance.Enabled = true
            end)

            Items["RealDropdown"]:OnHoverLeave(function()
                if Dropdown.IsOpen then
                    return 
                end

                Items["ArrowIcon"]:Tween(nil, {ImageColor3 = FromRGB(141, 141, 150)})
                Items["Gradient"].Instance.Enabled = false
            end)

            local RenderStepped 

            function Dropdown:SetOpen(Bool)
                if Debounce then 
                    return
                end

                Dropdown.IsOpen = Bool

                Debounce = true 

                if Dropdown.IsOpen then 
                    Items["OptionHolder"].Instance.Visible = true
                    Items["OptionHolder"].Instance.Parent = Library.Holder.Instance

                    Items["ArrowIcon"]:Tween(nil, {Rotation = 180, ImageColor3 = FromRGB(255, 255, 255)})
                    Items["Gradient"].Instance.Enabled = true
                    
                    Library:Thread(function()
                        for Index, Value in Dropdown.OptionsWithIndexes do 
                            task.spawn(function()
                                Value:RefreshPosition(true)
                            end)
                            task.wait(0.05)
                        end
                    end)
                    
                    local searchPad = Dropdown.SearchEnabled and 32 or 0
                    local bulkPad = Dropdown.Multi and ((IsMobile and 30 or 24) + 4) or 0
                    local function fitPopup()
                        local holder = Library.Holder.Instance
                        local button = Items["RealDropdown"].Instance
                        local popup = Items["OptionHolder"].Instance
                        local bounds = holder.AbsoluteSize
                        if bounds.X < 16 or bounds.Y < 16 then return end
                        local origin = button.AbsolutePosition - holder.AbsolutePosition
                        local popupW = button.AbsoluteSize.X
                        if Dropdown.Multi then
                            popupW = math.max(popupW, IsMobile and 250 or 220)
                        end
                        popupW = math.min(popupW, bounds.X - 12)
                        local bottom = bounds.Y - 6
                        if IsMobile and UserInputService.OnScreenKeyboardVisible then
                            local keyboardTop = UserInputService.OnScreenKeyboardPosition.Y - holder.AbsolutePosition.Y
                            if keyboardTop > 20 then bottom = math.min(bottom, keyboardTop - 6) end
                        end
                        local below = MathClamp(origin.Y + button.AbsoluteSize.Y + 5, 6, bottom)
                        local above = MathClamp(origin.Y - 5, 6, bottom)
                        local preferred = Dropdown.OptionHolderSize + searchPad + bulkPad
                        local opensAbove = bottom - below < preferred and above - 6 > bottom - below
                        local popupH = MathClamp(preferred, 1, math.max(1, opensAbove and above - 6 or bottom - below))
                        popup.Position = UDim2FromOffset(MathClamp(origin.X, 6, math.max(6, bounds.X - popupW - 6)),
                            opensAbove and above - popupH or below)
                        popup.Size = UDim2FromOffset(popupW, popupH)
                    end
                    fitPopup()
                    RenderStepped = Library:Connect(RunService.RenderStepped, fitPopup)

                    for Index, Value in Library.OpenFrames do 
                        if Value ~= Dropdown and not Dropdown.Section.IsSettings then 
                            Value:SetOpen(false)
                        end
                    end

                    Library.OpenFrames[Dropdown] = Dropdown 
                else
                    if not Dropdown.IsOpen then
                        for Index, Value in Dropdown.OptionsWithIndexes do 
                            task.spawn(function()
                                Value:RefreshPosition(false)
                            end)
                        end
                    end

                    if Library.OpenFrames[Dropdown] then 
                        Library.OpenFrames[Dropdown] = nil
                    end

                    if RenderStepped then 
                        Library:Disconnect(RenderStepped.Name)
                        RenderStepped = nil
                    end

                    Items["ArrowIcon"]:Tween(nil, {Rotation = 0, ImageColor3 = FromRGB(141, 141, 150)})
                    Items["Gradient"].Instance.Enabled = false
                end

                local Descendants = Items["OptionHolder"].Instance:GetDescendants()
                TableInsert(Descendants, Items["OptionHolder"].Instance)

                local NewTween

                for Index, Value in Descendants do 
                    local TransparencyProperty = Tween:GetProperty(Value)

                    if not TransparencyProperty then
                        continue 
                    end

                    if not Value.ClassName:find("UI") then 
                        Value.ZIndex = Dropdown.IsOpen and (Value == Items["OptionHolder"].Instance and 12 or 13) or 1
                    end

                    if type(TransparencyProperty) == "table" then 
                        for _, Property in TransparencyProperty do 
                            NewTween = Tween:FadeItem(Value, Property, Bool, Library.FadeSpeed)
                        end
                    else
                        NewTween = Tween:FadeItem(Value, TransparencyProperty, Bool, Library.FadeSpeed)
                    end
                end
                
                NewTween.Tween.Completed:Once(function()
                    Debounce = false 
                    Items["OptionHolder"].Instance.Visible = Dropdown.IsOpen
                    task.wait(0.2)
                    Items["OptionHolder"].Instance.Parent = not Dropdown.IsOpen and Library.UnusedHolder.Instance or Library.Holder.Instance
                end)
            end

            function Dropdown:Set(Option, SkipCallback)
                if Dropdown.Multi then 
                    if type(Option) ~= "table" then 
                        return
                    end
 
                    local Picked = {}
                    for _, Value in Option do
                        if type(Value) == "string" then
                            Picked[Value] = true
                        end
                    end
                    for Name, OptionData in Dropdown.Options do
                        if not Picked[Name] then
                            OptionData.Selected = false
                            OptionData:Toggle("Inactive")
                        end
                    end

                    Dropdown.Value = Option
                    Library.Flags[Dropdown.Flag] = Option

                    for Index, Value in Option do
                        local OptionData = Dropdown.Options[Value]
                         
                        if not OptionData then
                            continue
                        end

                        OptionData.Selected = true 
                        OptionData:Toggle("Active")
                    end

                    local Labels = {}
                    for _, Value in Option do
                        if type(Value) == "string" then
                            TableInsert(Labels, Value)
                        end
                    end
                    Items["Value"].Instance.Text = #Labels > 0 and TableConcat(Labels, ", ") or "..."
                else
                    if not Dropdown.Options[Option] then
                        return
                    end

                    local OptionData = Dropdown.Options[Option]

                    Dropdown.Value = Option
                    Library.Flags[Dropdown.Flag] = Option

                    for Index, Value in Dropdown.Options do
                        if Value ~= OptionData then
                            Value.Selected = false 
                            Value:Toggle("Inactive")
                        else
                            Value.Selected = true 
                            Value:Toggle("Active")
                        end
                    end

                    Items["Value"].Instance.Text = Option
                end

                if Dropdown.Callback and not SkipCallback then   
                    Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                end
            end

            function Dropdown:Add(Option)
                local OptionButton = Instances:Create("TextButton", {
                    Parent = Items["Holder"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, IsMobile and 38 or 20),
                    BorderSizePixel = 0,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                local OptionAccent = Instances:Create("Frame", {
                    Parent = OptionButton.Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 0.5),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0.5, 0),
                    Size = UDim2New(0, 6, 0, 6),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  --OptionAccent:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UIGradient", {
                    Parent = OptionAccent.Instance,
                    Name = "\0",
                    Enabled = true,
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Instances:Create("UICorner", {
                    Parent = OptionAccent.Instance,
                    Name = "\0"
                })
                
                local OptionText = Instances:Create("TextLabel", {
                    Parent = OptionAccent.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    TextTransparency = 0.30000001192092896,
                    Text = Option,
                    Size = UDim2New(0, 0, 0, 15),
                    AnchorPoint = Vector2New(0, 0.5),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 30, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  OptionText:AddToTheme({TextColor3 = "Text"})
                
                local OptionData = {
                    Button = OptionButton,
                    Name = Option,
                    OptionText = OptionText,
                    OptionAccent = OptionAccent,
                    Selected = false
                }
                
                function OptionData:Toggle(Value)
                    if Value == "Active" then
                        OptionText:Tween(nil, {TextTransparency = 0, Position = UDim2New(0, 15, 0.5, 0)})
                        OptionAccent:Tween(nil, {BackgroundTransparency = 0})
                    else
                        OptionText:Tween(nil, {TextTransparency = 0.3, Position = UDim2New(0, 0, 0.5, 0)})
                        OptionAccent:Tween(nil, {BackgroundTransparency = 1})
                    end
                end

                function OptionData:RefreshPosition(Bool)
                    if Bool then 
                        if OptionData.Selected then
                            OptionAccent:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0.5, 0)})
                            OptionText:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 15, 0.5, 0)})
                        else
                            OptionText:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0.5, 0)})
                        end
                    else
                        if OptionData.Selected then
                            OptionAccent.Instance.Position = UDim2New(0, 30, 0.5, 0)
                            OptionText.Instance.Position = UDim2New(0, 45, 0.5, 0)
                        else
                            OptionText.Instance.Position = UDim2New(0, 30, 0.5, 0)
                        end
                    end

                    --if Bool then
                        --OptionAccent:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0.5, 0)})
                    --else
                        --OptionAccent.Instance.Position = UDim2New(0, 30, 0.5, 0)
                    --end
                    
                    --[[
                    if Bool then 
                        if OptionData.Selected then 
                            OptionAccent:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0.5, 0)})
                            OptionText:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 15, 0.5, 0)})
                        else
                            OptionText:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0.5, 0)})
                        end
                    else
                        if OptionData.Selected then
                            OptionAccent.Instance.Position = UDim2New(0, 30, 0.5, 0)
                            OptionText.Instance.Position = UDim2New(0, 45, 0.5, 0)
                        else
                            OptionText.Instance.Position = UDim2New(0, 30, 0.5, 0)
                        end
                    end
                    --]]
                end

                function OptionData:Set()
                    OptionData.Selected = not OptionData.Selected

                    if Dropdown.Multi then 
                        local Index = TableFind(Dropdown.Value, OptionData.Name)

                        if Index then 
                            TableRemove(Dropdown.Value, Index)
                        else
                            TableInsert(Dropdown.Value, OptionData.Name)
                        end

                        OptionData:Toggle(Index and "Inactive" or "Active")

                        Library.Flags[Dropdown.Flag] = Dropdown.Value

                        local TextFormat = #Dropdown.Value > 0 and TableConcat(Dropdown.Value, ", ") or "..."
                        Items["Value"].Instance.Text = TextFormat
                    else
                        if OptionData.Selected then 
                            Dropdown.Value = OptionData.Name
                            Library.Flags[Dropdown.Flag] = OptionData.Name

                            OptionData.Selected = true
                            OptionData:Toggle("Active")

                            for Index, Value in Dropdown.Options do 
                                if Value ~= OptionData then
                                    Value.Selected = false 
                                    Value:Toggle("Inactive")
                                end
                            end

                            Items["Value"].Instance.Text = OptionData.Name
                        else
                            Dropdown.Value = nil
                            Library.Flags[Dropdown.Flag] = nil

                            OptionData.Selected = false
                            OptionData:Toggle("Inactive")

                            Items["Value"].Instance.Text = "..."
                        end
                    end

                    if Dropdown.Callback then
                        Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                    end
                end

                OptionData.Button:Connect("Activated", function()
                    OptionData:Set()
                end)

                Dropdown.Options[OptionData.Name] = OptionData
                Dropdown.OptionsWithIndexes[#Dropdown.OptionsWithIndexes+1] = OptionData
                Dropdown.FilterRows[Option] = OptionButton
                OptionData:RefreshPosition(false)

                return OptionData
            end

            function Dropdown:Remove(Option)
                local data = Dropdown.Options[Option]
                if data then
                    data.Button:Clean()
                    Dropdown.Options[Option] = nil
                    if Dropdown.OptionsWithIndexes then
                        for Index = #Dropdown.OptionsWithIndexes, 1, -1 do
                            local Row = Dropdown.OptionsWithIndexes[Index]
                            if Row == data or (Row and Row.Name == Option) then
                                TableRemove(Dropdown.OptionsWithIndexes, Index)
                            end
                        end
                    end
                end
                if Dropdown.FilterRows then
                    Dropdown.FilterRows[Option] = nil
                end
            end

            function Dropdown:Refresh(List)
                local Names = {}
                for Name in Dropdown.Options do
                    TableInsert(Names, Name)
                end
                for _, Name in Names do
                    Dropdown:Remove(Name)
                end
                if Dropdown.OptionsWithIndexes then
                    table.clear(Dropdown.OptionsWithIndexes)
                end

                List = List or {}
                for _, Value in ipairs(List) do
                    Dropdown:Add(Value)
                end
            end

            Items["RealDropdown"]:Connect("Activated", function()
                Dropdown:SetOpen(not Dropdown.IsOpen)
            end)

            if Items["SelectAll"] then
                Items["SelectAll"]:Connect("Activated", function()
                    local names = {}
                    for _, opt in Dropdown.OptionsWithIndexes do
                        TableInsert(names, opt.Name)
                    end
                    Dropdown:Set(names)
                end)
                Items["SelectNone"]:Connect("Activated", function()
                    Dropdown:Set({})
                end)
            end

            Library:Connect(UserInputService.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if Dropdown.IsOpen then
                        if Library:IsPointOverFrame(Items["OptionHolder"], Input.Position)
                            or Library:IsPointOverFrame(Items["RealDropdown"], Input.Position) then
                            return
                        end

                        Dropdown:SetOpen(false)
                    end
                end
            end)

            Items["RealDropdown"]:Connect("Changed", function(Property)
                if Property == "AbsolutePosition" and Dropdown.IsOpen then
                    local column = Dropdown.Section.Items["Section"].Instance.Parent
                    if column and Library:IsClipped(Items["RealDropdown"].Instance, column) then
                        Dropdown:SetOpen(false)
                    end
                end
            end)

            for Index, Value in Dropdown.Items do 
                Dropdown:Add(Value)
            end

            if Dropdown.SearchEnabled and Items["SearchField"] then
                Items["SearchField"]:Connect("Changed", function()
                    local q = StringLower(Items["SearchField"].Instance.Text)
                    for name, row in Dropdown.FilterRows do
                        if row and row.Instance then
                            local nm = StringLower(tostring(name))
                            row.Instance.Visible = q == "" or string.find(nm, q, 1, true) ~= nil
                        end
                    end
                end)
            end

            if Dropdown.Default then 
                Dropdown:Set(Dropdown.Default, true)
            end

            Library.SetFlags[Dropdown.Flag] = function(Value)
                Dropdown:Set(Value)
            end

            if Data.Tooltip or Data.tooltip then
                Library:AttachTooltip(Items["Dropdown"].Instance, Data.Tooltip or Data.tooltip)
            end

            Dropdown.Section.Elements[#Dropdown.Section.Elements+1] = Dropdown
            Library:MarkSearch(Dropdown, Items["Dropdown"].Instance, nil, false)
            return Dropdown
        end

        Library.Sections.Label = function(self, Name)
            local Label = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Name or "Label"
            }

            local Items = { } do 
                Items["Label"] = Instances:Create("Frame", {
                    Parent = Label.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 20),
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Label"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = Label.Name,
                    TextWrapped = true,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2New(1, -36, 0, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 30, 0, 5),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = 14,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})          
            end

            --Label.Section.Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Label.Section.Items["Content"].Instance.AbsoluteSize.X - 180)

            function Label:SetText(Text)
                Text = tostring(Text)
                Items["Text"].Instance.Text = Text
            end

            function Label:SetVisibility(Bool)
                Items["Label"].Instance.Visible = Bool
            end

            function Label:RefreshPosition(Bool)
                if Bool then 
                    Items["Text"]:Tween(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 5)})

                    if Items["SubElements"] then
                        Items["SubElements"]:Tween(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 30)})
                        Tween:Create(Items["Label"].Instance:FindFirstChild("nig"), TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(1, -16, 1, -6)}, true)
                    end
                else 
                    Items["Text"].Instance.Position = UDim2New(0, 30, 0, 5)

                    if Items["SubElements"] then
                        Items["SubElements"]:Tween(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 30, 0, 30)})
                        Tween:Create(Items["Label"].Instance:FindFirstChild("nig"), TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(1, 30, 1, -6)}, true)
                    end
                end
            end

            function Label:Colorpicker(Data)
                Data = Data or { }
                local pickerName = Data.Name or Data.name
                if pickerName and Label._searchLabel then
                    Label._searchLabel = Label._searchLabel .. " " .. StringLower(tostring(pickerName))
                end

                local Colorpicker = {
                    Window = Label.Window,
                    Page = Label.Page,
                    Section = Label.Section,

                    Flag = Data.Flag or Data.flag or Library:NextFlag(),
                    Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255),
                    Callback = Data.Callback or Data.callback or function() end,
                    Alpha = Data.Alpha or Data.alpha or false
                }

                if not Items["SubElements"] then
                    Items["SubElements"] = Instances:Create("Frame", {
                        Parent = Items["Label"].Instance,
                        Name = "\0",
                        Size = UDim2New(1, 0, 0, 30),
                        Position = UDim2New(0, 0, 0, 30),
                        BorderColor3 = FromRGB(0, 0, 0),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(27, 26, 29)
                    })  Items["SubElements"]:AddToTheme({BackgroundColor3 = "Element"})
                    
                    Instances:Create("UICorner", {
                        Parent = Items["SubElements"].Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 5)
                    })
                    
                    Instances:Create("UIListLayout", {
                        Parent = Items["SubElements"].Instance,
                        Name = "\0",
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDimNew(0, 5),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Instances:Create("UIPadding", {
                        Parent = Items["SubElements"].Instance,
                        Name = "\0",
                        PaddingLeft = UDimNew(0, 6)
                    })                
                end

                --Label.Section.Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Label.Section.Items["Content"].Instance.AbsoluteSize.X - 180)

                local NewColorpicker, ColorpickerItems = Library:CreateColorpicker({
                    Parent = Items["SubElements"],
                    Page = Colorpicker.Page,
                    Section = Colorpicker.Section,
                    Flag = Colorpicker.Flag,
                    Default = Colorpicker.Default,
                    Callback = Colorpicker.Callback,
                    Parent2 = Items["Label"],
                    Alpha = Colorpicker.Alpha
                })

                return NewColorpicker
            end

            Label.Section.Elements[#Label.Section.Elements+1] = Label
            Library:MarkSearch(Label, Items["Label"].Instance, Label.Name)
            return Label
        end

        function Library:CreateKeybind(Data)
            Data = Data or {}
            local p = Data.Parent
            local inst = (typeof(p) == "table" and p.Instance) or p
            local fakeSection = {
                Window = Data.Window or (Data.Page and Data.Page.Window),
                Page = Data.Page,
                Items = { Content = { Instance = inst } },
                Elements = {},
            }
            return Library.Sections.Keybind(fakeSection, Data)
        end

        Library.Sections.Keybind = function(self, Data)
            Data = Data or { }

            local modeDefault = Data.Mode or Data.mode
            if typeof(modeDefault) ~= "string" or not TableFind({ "Toggle", "Hold", "Always" }, modeDefault) then
                modeDefault = "Toggle"
            end

            local syncFlag = Data.syncFlag or Data.SyncFlag
            if syncFlag == "" then
                syncFlag = nil
            end

            local Keybind = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Keybind",
                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Default = Data.Default or Data.default or Enum.KeyCode.RightShift,
                Callback = Data.Callback or Data.callback or function() end,
                Mode = modeDefault,
                syncFlag = syncFlag,

                Value = "",
                ModeSelected = "",
                Toggled = false,
                Picking = false,
                CodeName = nil,
                _modeMenuConn = nil,
            }

            local Items = { } do
                Items["Label"] = Instances:Create("Frame", {
                    Parent = Keybind.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 20),
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["SubElements"] = Instances:Create("Frame", {
                    Parent = Items["Label"].Instance,
                    Name = "\0",
                    Size = UDim2New(1, 0, 0, 30),
                    Position = UDim2New(0, 0, 0, 30),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["SubElements"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["SubElements"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })
                
                Instances:Create("UIListLayout", {
                    Parent = Items["SubElements"].Instance,
                    Name = "\0",
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDimNew(0, 5),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Instances:Create("UIPadding", {
                    Parent = Items["SubElements"].Instance,
                    Name = "\0",
                    PaddingLeft = UDimNew(0, 6)
                })
                
                Items["KeyButton"] = Instances:Create("TextButton", {
                    Parent = Items["SubElements"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = "MouseButton2",
                    AutoButtonColor = false,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    SelectionOrder = 2,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["KeyButton"]:AddToTheme({TextColor3 = "Text"})
                
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Label"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = Keybind.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 5),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})
                
                Items["Modes"] = Instances:Create("Frame", {
                    Parent = Items["Label"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    Position = UDim2New(1, 0, 0, 0),
                    Size = UDim2New(0, 118, 0, 25),
                    ZIndex = 4,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["Modes"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["Modes"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Instances:Create("UIStroke", {
                    Parent = Items["Modes"].Instance,
                    Name = "\0",
                    Thickness = 1,
                    Transparency = 0.5,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Color = FromRGB(60, 90, 160)
                }):AddToTheme({Color = "Accent"})

                Items["ModeSelect"] = Instances:Create("TextButton", {
                    Parent = Items["Modes"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.15,
                    Text = "Toggle  ▾",
                    AutoButtonColor = false,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 5,
                    TextSize = 13,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["ModeSelect"]:AddToTheme({TextColor3 = "Text"})

                Items["ModeList"] = Instances:Create("Frame", {
                    Parent = Library.Holder.Instance,
                    Name = "\0",
                    Visible = false,
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundColor3 = FromRGB(22, 22, 26),
                    BorderSizePixel = 0,
                    Size = UDim2New(0, 116, 0, 66),
                    ZIndex = 200,
                })  Items["ModeList"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["ModeList"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })

                Instances:Create("UIListLayout", {
                    Parent = Items["ModeList"].Instance,
                    Name = "\0",
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = UDimNew(0, 0),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                local function positionModeList()
                    local m = Items["Modes"].Instance
                    local abs = m.AbsolutePosition
                    local sz = m.AbsoluteSize
                    Items["ModeList"].Instance.Position = UDim2FromOffset(abs.X, abs.Y + sz.Y + 2)
                end
                local function closeModeMenu()
                    Items["ModeList"].Instance.Visible = false
                    if Keybind._modeMenuConn then
                        Library:Disconnect(Keybind._modeMenuConn.Name)
                        Keybind._modeMenuConn = nil
                    end
                end

                local function makeModeOption(label, order)
                    local B = Instances:Create("TextButton", {
                        Parent = Items["ModeList"].Instance,
                        Name = "\0",
                        LayoutOrder = order,
                        FontFace = Library.Font,
                        TextColor3 = FromRGB(240, 240, 240),
                        TextTransparency = 0.2,
                        Text = label,
                        AutoButtonColor = false,
                        Size = UDim2New(1, 0, 0, 22),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 201,
                        TextSize = 13,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })  B:AddToTheme({TextColor3 = "Text"})
                    B:Connect("MouseButton1Click", function()
                        closeModeMenu()
                        Keybind:SetMode(label, false)
                    end)
                    return B
                end

                makeModeOption("Toggle", 1)
                makeModeOption("Hold", 2)
                makeModeOption("Always", 3)

                Items["ModeSelect"]:Connect("MouseButton1Click", function()
                    if Items["ModeList"].Instance.Visible then
                        closeModeMenu()
                        return
                    end
                    positionModeList()
                    Items["ModeList"].Instance.Size = UDim2New(0, Items["Modes"].Instance.AbsoluteSize.X, 0, 66)
                    Items["ModeList"].Instance.Visible = true
                    if Keybind._modeMenuConn then
                        Library:Disconnect(Keybind._modeMenuConn.Name)
                    end
                    Keybind._modeMenuConn = Library:Connect(UserInputService.InputBegan, function(Input)
                        if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                            return
                        end
                        if Library:IsMouseOverFrame(Items["ModeList"]) or Library:IsMouseOverFrame(Items["Modes"]) then
                            return
                        end
                        closeModeMenu()
                    end)
                end)
            end

            --Keybind.Section.Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Keybind.Section.Items["Content"].Instance.AbsoluteSize.X - 180)

            local KeyListItem 

            if Library.KeyList then 
                KeyListItem = Library.KeyList:Add("", "")
            end

            local function keyListStatusOn()
                if Keybind.syncFlag then
                    return Library.Flags[Keybind.syncFlag] == true
                end
                return Keybind.Toggled
            end

            local Update = function()
                if KeyListItem then
                    KeyListItem:Set(Data.Name, Keybind.Value)
                    KeyListItem:SetStatus(keyListStatusOn())
                end
            end

            function Keybind:RefreshPosition(Bool)
                if Bool then 
                    Items["Text"]:Tween(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 5)})
                    Items["SubElements"]:Tween(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 30)})
                    Items["Modes"]:Tween(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(1, 0, 0, 0)})
                else
                    Items["Text"].Instance.Position = UDim2New(0, 30, 0, 5)
                    Items["SubElements"].Instance.Position = UDim2New(0, 30, 0, 30)
                    Items["Modes"].Instance.Position = UDim2New(1, 30, 0, 0)
                end
            end

            function Keybind:SetMode(Mode, SkipCallback)
                Keybind.ModeSelected = Mode
                if Items["ModeSelect"] then
                    Items["ModeSelect"].Instance.Text = Mode .. "  ▾"
                end

                Library.Flags[Keybind.Flag] = {
                    Mode = Keybind.ModeSelected,
                    Key = Keybind.Key,
                    Toggled = Keybind.Toggled
                }

                if Data.Callback and not SkipCallback then
                    Library:SafeCall(Data.Callback, Keybind.Toggled)
                end
            end

            function Keybind:Press(Bool)
                if Keybind.ModeSelected == "Toggle" then 
                    Keybind.Toggled = not Keybind.Toggled
                elseif Keybind.ModeSelected == "Hold" then 
                    Keybind.Toggled = Bool
                elseif Keybind.ModeSelected == "Always" then 
                    Keybind.Toggled = true
                end

                Library.Flags[Keybind.Flag] = {
                    Mode = Keybind.ModeSelected,
                    Key = Keybind.Key,
                    Toggled = Keybind.Toggled
                }

                if Data.Callback then 
                    Library:SafeCall(Data.Callback, Keybind.Toggled)
                end

                Update()
            end

            function Keybind:Get()
                return Keybind.Key, Keybind.ModeSelected, Keybind.Toggled
            end

            function Keybind:Set(Key, SkipCallback)
                if typeof(Key) == "EnumItem" then
                    Keybind.Key = tostring(Key)
                    if Key.EnumType == Enum.KeyCode then
                        local kn = Key.Name == "Backspace" and "None" or Key.Name
                        Keybind.CodeName = (kn == "None") and nil or kn
                        local disp = Keys[kn] or kn
                        Keybind.Value = disp
                        Items["KeyButton"].Instance.Text = disp
                    else
                        Keybind.CodeName = nil
                        Keybind.Value = Key.Name or tostring(Key)
                        Items["KeyButton"].Instance.Text = Keybind.Value
                    end

                    Library.Flags[Keybind.Flag] = {
                        Mode = Keybind.ModeSelected,
                        Key = Keybind.Key,
                        Toggled = Keybind.Toggled
                    }

                    if Data.Callback and not SkipCallback then
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                elseif type(Key) == "table" then
                    local rk = Key.Key
                    if typeof(rk) ~= "EnumItem" and type(rk) == "string" and rk ~= "" and rk ~= "None" then
                        local Resolved
                        local EnumType, EnumName = string.match(rk, "^Enum%.(%w+)%.(.+)$")
                        if EnumType and Enum[EnumType] then
                            local OkItem, Item = pcall(function()
                                return Enum[EnumType][EnumName]
                            end)
                            if OkItem and typeof(Item) == "EnumItem" then
                                Resolved = Item
                            end
                        end
                        if not Resolved then
                            local OkItem, Item = pcall(function()
                                return Enum.KeyCode[rk]
                            end)
                            if OkItem and typeof(Item) == "EnumItem" then
                                Resolved = Item
                            end
                        end
                        if not Resolved then
                            local OkItem, Item = pcall(function()
                                return Enum.UserInputType[rk]
                            end)
                            if OkItem and typeof(Item) == "EnumItem" then
                                Resolved = Item
                            end
                        end
                        if Resolved then
                            rk = Resolved
                        end
                    end
                    if typeof(rk) == "EnumItem" then
                        Keybind.Key = tostring(rk)
                        if rk.EnumType == Enum.KeyCode then
                            local kn = rk.Name == "Backspace" and "None" or rk.Name
                            Keybind.CodeName = (kn == "None") and nil or kn
                            local disp = Keys[kn] or kn
                            Keybind.Value = disp
                            Items["KeyButton"].Instance.Text = disp
                        else
                            Keybind.CodeName = nil
                            Keybind.Value = rk.Name or tostring(rk)
                            Items["KeyButton"].Instance.Text = Keybind.Value
                        end
                    else
                        Keybind.Key = tostring(rk)
                        Keybind.CodeName = nil
                        Keybind.Value = tostring(rk)
                        Items["KeyButton"].Instance.Text = Keybind.Value
                    end

                    if Key.Mode then
                        Keybind:SetMode(Key.Mode, true)
                    else
                        Keybind:SetMode("Toggle", true)
                    end

                    if Key.Toggled ~= nil then
                        Keybind.Toggled = Key.Toggled and true or false
                        Library.Flags[Keybind.Flag] = {
                            Mode = Keybind.ModeSelected,
                            Key = Keybind.Key,
                            Toggled = Keybind.Toggled,
                        }
                    end

                    if Data.Callback and not SkipCallback then
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                elseif TableFind({ "Toggle", "Hold", "Always" }, Key) then
                    Keybind:SetMode(Key, SkipCallback)

                    if Data.Callback and not SkipCallback then
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                end

                Keybind.Picking = false
            end

            Items["KeyButton"]:Connect("MouseButton1Click", function()
                if Keybind.Picking then return end
                Keybind.Picking = true 

                Items["KeyButton"].Instance.Text = "."
                Library:Thread(function()
                    local Count = 1

                    while true do 
                        if not Keybind.Picking then 
                            break
                        end

                        if Count == 4 then
                            Count = 1
                        end

                        Items["KeyButton"].Instance.Text = Count == 1 and "." or Count == 2 and ".." or Count == 3 and "..."
                        Count += 1
                        task.wait(0.35)
                    end
                end)

                local InputBegan
                InputBegan = Library:Connect(UserInputService.InputBegan, function(Input)
                    if Input.UserInputType == Enum.UserInputType.Keyboard then 
                        Keybind:Set(Input.KeyCode)
                    else
                        Keybind:Set(Input.UserInputType)
                    end

                    Library:Disconnect(InputBegan.Name)
                    InputBegan = nil
                end)
            end)

            Library:Connect(UserInputService.InputBegan, function(Input)
                if Keybind.Picking then
                    return
                end
                if UserInputService:GetFocusedTextBox() ~= nil then
                    return
                end
                if Keybind.Value == "None" or Keybind.Value == nil or Keybind.Value == "" then
                    return
                end

                local matched = false
                if Keybind.CodeName then
                    matched = Input.UserInputType == Enum.UserInputType.Keyboard and Input.KeyCode.Name == Keybind.CodeName
                elseif Keybind.Key then
                    matched = tostring(Input.UserInputType) == Keybind.Key
                end

                if matched then
                    local now = tick()
                    if Keybind._lastInputAt and (now - Keybind._lastInputAt) < 0.08 then
                        return
                    end
                    Keybind._lastInputAt = now
                    if Keybind.ModeSelected == "Toggle" then
                        Keybind:Press()
                    elseif Keybind.ModeSelected == "Hold" then
                        Keybind:Press(true)
                    elseif Keybind.ModeSelected == "Always" then
                        Keybind:Press(true)
                    end
                end

                if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                    if not Keybind.IsOpen then
                        return
                    end

                    if (Items["KeybindWindow"] and Library:IsMouseOverFrame(Items["KeybindWindow"]))
                        or (Items["OptionHolder"] and Library:IsMouseOverFrame(Items["OptionHolder"])) then
                        return
                    end

                    Keybind:SetOpen(false)
                end
            end)

            Library:Connect(UserInputService.InputEnded, function(Input)
                if Keybind.Picking then
                    return
                end
                if UserInputService:GetFocusedTextBox() ~= nil then
                    return
                end
                if Keybind.Value == "None" or Keybind.Value == nil or Keybind.Value == "" then
                    return
                end

                local matched = false
                if Keybind.CodeName then
                    matched = Input.UserInputType == Enum.UserInputType.Keyboard and Input.KeyCode.Name == Keybind.CodeName
                elseif Keybind.Key then
                    matched = tostring(Input.UserInputType) == Keybind.Key
                end

                if matched then
                    local now = tick()
                    if Keybind._lastInputEndAt and (now - Keybind._lastInputEndAt) < 0.06 then
                        return
                    end
                    Keybind._lastInputEndAt = now
                    if Keybind.ModeSelected == "Hold" then
                        Keybind:Press(false)
                    elseif Keybind.ModeSelected == "Always" then
                        Keybind:Press(true)
                    end
                end
            end)

            if Keybind.Default then 
                Keybind:Set({
                    Mode = Keybind.Mode or "Toggle",
                    Key = Keybind.Default,
                }, true)
            end

            Library.SetFlags[Keybind.Flag] = function(Value)
                Keybind:Set(Value, true)
                if type(Value) == "table" and Value.Toggled and Data.Callback then
                    Library:SafeCall(Data.Callback, Keybind.Toggled)
                end
            end

            if Keybind.syncFlag then
                Library.KeybindFlagListeners[Keybind.syncFlag] = Library.KeybindFlagListeners[Keybind.syncFlag] or {}
                TableInsert(Library.KeybindFlagListeners[Keybind.syncFlag], Update)
            end

            if Data.Tooltip or Data.tooltip then
                Library:AttachTooltip(Items["Label"].Instance, Data.Tooltip or Data.tooltip)
            end

            TableInsert(Library.KeybindRows, Items["Label"].Instance)
            local showRows = Library.Flags.ShowKeybindRows
            if showRows == nil then
                showRows = not IsMobile
            end
            Items["Label"].Instance.Visible = showRows ~= false

            Keybind.Section.Elements[#Keybind.Section.Elements+1] = Keybind
            Library:MarkSearch(Keybind, Items["Label"].Instance, nil, false)
            return Keybind 
        end

        Library.Sections.Textbox = function(self, Data)
            Data = Data or { }

            local Textbox = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Default = Data.Default or Data.default or "",
                Callback = Data.Callback or Data.callback or function() end,
                Placeholder = Data.Placeholder or Data.placeholder or "Placeholder",
                Numeric = Data.Numeric or Data.numeric or false,
                Finished = Data.Finished or Data.finished or false,

                Value = ""
            }

            local Items = { } do 
                Items["Textbox"] = Instances:Create("Frame", {
                    Parent = Textbox.Section.Items["Content"].Instance,
                    Name = "\0",
                    Active = true,
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 1,
                    Selectable = true,
                    Size = UDim2New(1, 0, 0, 32),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                }) 
                
                Instances:Create("UICorner", {
                    Parent = Items["Textbox"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })
                
                Items["Background"] = Instances:Create("Frame", {
                    Parent = Items["Textbox"].Instance,
                    Name = "\0",
                    Active = true,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 1, 0),
                    Selectable = true,
                    ZIndex = 2,
                    ClipsDescendants = true,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["Background"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 4)
                })
                
                Items["Input"] = Instances:Create("TextBox", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    ZIndex = 2,
                    Size = UDim2New(1, -20, 0, 15),
                    Position = UDim2New(0, 10, 0, 8),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    PlaceholderColor3 = FromRGB(185, 185, 185),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    PlaceholderText = Textbox.Placeholder,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Input"]:AddToTheme({TextColor3 = "Text"})               
            end
            
            function Textbox:Get()
                return Textbox.Value
            end

            function Textbox:SetVisibility(Bool)
                Items["Textbox"].Instance.Visible = Bool
            end

            function Textbox:RefreshPosition(Bool)
                if Bool then
                    Items["Background"]:Tween(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 0)})
                else
                    Items["Background"].Instance.Position = UDim2New(0, 30, 0, 0)
                end
            end

            function Textbox:Set(Value)
                if Textbox.Numeric then
                    if (not tonumber(Value)) and StringLen(tostring(Value)) > 0 then
                        Value = Textbox.Value
                    end
                end

                Textbox.Value = Value
                Items["Input"].Instance.Text = Value
                Library.Flags[Textbox.Flag] = Value

                if Textbox.Callback then
                    Library:SafeCall(Textbox.Callback, Value)
                end
            end

            if Textbox.Finished then 
                Items["Input"]:Connect("FocusLost", function(PressedEnterQuestionMark)
                    if PressedEnterQuestionMark then
                        Textbox:Set(Items["Input"].Instance.Text)
                    end
                end)
            else
                Library:Connect(Items["Input"].Instance:GetPropertyChangedSignal("Text"), function()
                    Textbox:Set(Items["Input"].Instance.Text)
                end)
            end

            if Textbox.Default then
                Textbox:Set(Textbox.Default)
            end

            Library.SetFlags[Textbox.Flag] = function(Value)
                Textbox:Set(Value)
            end

            if Data.Tooltip or Data.tooltip then
                Library:AttachTooltip(Items["Textbox"].Instance, Data.Tooltip or Data.tooltip)
            end

            Textbox.Section.Elements[#Textbox.Section.Elements+1] = Textbox
            Library:MarkSearch(Textbox, Items["Textbox"].Instance, Textbox.Placeholder)
            return Textbox
        end

        Library.Sections.Listbox = function(self, Data)
            -- basically just dropdowns so i jsut copied dropdowns
            Data = Data or { }

            local Dropdown = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Items = Data.Items or Data.items or { "One", "Two", "Three" },
                Default = Data.Default or Data.default or nil,
                Callback = Data.Callback or Data.callback or function() end,
                Size = Data.Size or Data.size or 125,
                Multi = Data.Multi or Data.multi or false,

                Value = { },
                Options = { },
                IsOpen = false
            }

            local Items = { } do 
                Items["Listbox"] = Instances:Create("Frame", {
                    Parent = Dropdown.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, Dropdown.Size),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["Search"] = Instances:Create("TextBox", {
                    Parent = Items["Listbox"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    CursorPosition = -1,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    ZIndex = 2,
                    Size = UDim2New(1, 0, 0, 30),
                    BorderSizePixel = 0,
                    PlaceholderColor3 = FromRGB(185, 185, 185),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    PlaceholderText = "Search..",
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["Search"]:AddToTheme({TextColor3 = "Text", BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Search"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 6)
                })
                
                Instances:Create("UIPadding", {
                    Parent = Items["Search"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 4),
                    PaddingLeft = UDimNew(0, 8)
                })

                Items["Background"] = Instances:Create("Frame", {
                    Parent = Items["Listbox"].Instance,
                    Name = "\0",
                    Active = true,
                    Size = UDim2New(1, 0, 1, -30),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Position = UDim2New(0, 0, 0, 30),
                    BackgroundColor3 = FromRGB(27, 26, 29),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                })  Items["Background"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Items["Holder"] = Instances:Create("ScrollingFrame", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    ScrollBarImageColor3 = FromRGB(0, 0, 0),
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = 2,
                    Size = UDim2New(1, -4, 1, -8),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Position = UDim2New(0, 0, 0, 4),
                    BackgroundColor3 = FromRGB(27, 26, 29),
                    ZIndex = 2,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2New(0, 0, 0, 0)
                })  Items["Holder"]:AddToTheme({ScrollBarImageColor3 = "Accent"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 6)
                })
                
                Instances:Create("UIListLayout", {
                    Parent = Items["Holder"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 4),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Instances:Create("UIPadding", {
                    Parent = Items["Holder"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 8),
                    PaddingBottom = UDimNew(0, 8),
                    PaddingRight = UDimNew(0, 12),
                    PaddingLeft = UDimNew(0, 8)
                })      
                
                Items["_"] = Instances:Create("Frame", {
                    Parent = Items["Listbox"].Instance,
                    Name = "\0",
                    Size = UDim2New(1, 0, 0, 10),
                    Position = UDim2New(0, 0, 0, 25),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["_"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("Frame", {
                    Parent = Items["_"].Instance,
                    Name = "\0",
                    Size = UDim2New(1, 0, 0, 1),
                    Position = UDim2New(0, 0, 1, -3),
                    AnchorPoint = Vector2New(0, 1),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29),
                }):AddToTheme({BackgroundColor3 = "Outline"})
            end

            function Dropdown:Get()
                return Dropdown.Value
            end

            function Dropdown:SetVisibility(Bool)
                Items["Listbox"].Instance.Visible = Bool
            end

            function Dropdown:RefreshPosition(Bool)
                if Bool then
                    Items["Background"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 30)})
                    Items["Search"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 0)})
                    Items["_"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 25)})
                else
                    Items["Background"].Instance.Position = UDim2New(0, 30, 0, 30)
                    Items["Search"].Instance.Position = UDim2New(0, 30, 0, 0)
                    Items["_"].Instance.Position = UDim2New(0, 30, 0, 25)
                end
            end

            function Dropdown:Set(Option)
                if Dropdown.Multi then 
                    if type(Option) ~= "table" then 
                        return
                    end

                    local Picked = {}
                    for _, Value in Option do
                        if type(Value) == "string" then
                            Picked[Value] = true
                        end
                    end
                    for Name, OptionData in Dropdown.Options do
                        if not Picked[Name] then
                            OptionData.Selected = false
                            OptionData:Toggle("Inactive")
                        end
                    end

                    Dropdown.Value = Option
                    Library.Flags[Dropdown.Flag] = Option

                    for Index, Value in Option do
                        local OptionData = Dropdown.Options[Value]
                         
                        if not OptionData then
                            continue
                        end

                        OptionData.Selected = true 
                        OptionData:Toggle("Active")
                    end
                else
                    if not Dropdown.Options[Option] then
                        return
                    end

                    local OptionData = Dropdown.Options[Option]

                    Dropdown.Value = Option
                    Library.Flags[Dropdown.Flag] = Option

                    for Index, Value in Dropdown.Options do
                        if Value ~= OptionData then
                            Value.Selected = false 
                            Value:Toggle("Inactive")
                        else
                            Value.Selected = true 
                            Value:Toggle("Active")
                        end
                    end
                end

                if Dropdown.Callback then   
                    Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                end
            end

            function Dropdown:Add(Option)
                local OptionButton = Instances:Create("TextButton", {
                    Parent = Items["Holder"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 20),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                local OptionAccent = Instances:Create("Frame", {
                    Parent = OptionButton.Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 0.5),
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Position = UDim2New(0, 0, 0.5, 0),
                    Size = UDim2New(0, 6, 0, 6),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  --OptionAccent:AddToTheme({BackgroundColor3 = "Accent"})
                
                Instances:Create("UIGradient", {
                    Parent = OptionAccent.Instance,
                    Name = "\0",
                    Enabled = true,
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Instances:Create("UICorner", {
                    Parent = OptionAccent.Instance,
                    Name = "\0"
                })
                
                local OptionText = Instances:Create("TextLabel", {
                    Parent = OptionButton.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    TextTransparency = 0.30000001192092896,
                    Text = Option,
                    Size = UDim2New(0, 0, 0, 15),
                    AnchorPoint = Vector2New(0, 0.5),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 14,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  OptionText:AddToTheme({TextColor3 = "Text"})
                
                local OptionData = {
                    Button = OptionButton,
                    Name = Option,
                    OptionText = OptionText,
                    IsSearching = false,
                    OptionAccent = OptionAccent,
                    Selected = false
                }
                
                function OptionData:Toggle(Value)
                    if Value == "Active" then
                        OptionText:Tween(nil, {TextTransparency = 0, Position = UDim2New(0, 15, 0.5, 0)})
                        OptionAccent:Tween(nil, {BackgroundTransparency = 0})
                    else
                        OptionText:Tween(nil, {TextTransparency = 0.3, Position = UDim2New(0, 0, 0.5, 0)})
                        OptionAccent:Tween(nil, {BackgroundTransparency = 1})
                    end
                end

                function OptionData:Search(Bool)
                    Library:Thread(function()
                        if Bool then 
                            OptionData.IsSearching = true
                            OptionText:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {TextTransparency = 1})
                            task.wait(0.08)
                            OptionButton:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2New(1, 0, 0, 0)})
                            
                            if OptionData.Selected then 
                                OptionAccent:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {BackgroundTransparency = 1})
                            end
                        else
                            OptionData.IsSearching = false
                            OptionText:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {TextTransparency = OptionData.Selected and 0 or 0.3})
                            task.wait(0.08)
                            OptionButton:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2New(1, 0, 0, 20)})
                            
                            if OptionData.Selected then 
                                OptionAccent:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {BackgroundTransparency = 0})
                            end
                        end
                    end)
                end

                function OptionData:Set()
                    OptionData.Selected = not OptionData.Selected

                    if Dropdown.Multi then 
                        local Index = TableFind(Dropdown.Value, OptionData.Name)

                        if Index then 
                            TableRemove(Dropdown.Value, Index)
                        else
                            TableInsert(Dropdown.Value, OptionData.Name)
                        end

                        OptionData:Toggle(Index and "Inactive" or "Active")

                        Library.Flags[Dropdown.Flag] = Dropdown.Value
                    else
                        if OptionData.Selected then 
                            Dropdown.Value = OptionData.Name
                            Library.Flags[Dropdown.Flag] = OptionData.Name

                            OptionData.Selected = true
                            OptionData:Toggle("Active")

                            for Index, Value in Dropdown.Options do 
                                if Value ~= OptionData and not Value.IsSearching then
                                    Value.Selected = false 
                                    Value:Toggle("Inactive")
                                end
                            end
                        else
                            Dropdown.Value = nil
                            Library.Flags[Dropdown.Flag] = nil

                            OptionData.Selected = false
                            OptionData:Toggle("Inactive")
                        end
                    end

                    if Dropdown.Callback then
                        Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                    end
                end

                OptionData.Button:Connect("MouseButton1Down", function()
                    OptionData:Set()
                end)

                Dropdown.Options[OptionData.Name] = OptionData
                return OptionData
            end

            function Dropdown:Remove(Option)
                if Dropdown.Options[Option] then
                    Dropdown.Options[Option].Button:Clean()
                    Dropdown.Options[Option] = nil
                end
            end

            function Dropdown:Refresh(List)
                local Names = {}
                for Name in Dropdown.Options do
                    TableInsert(Names, Name)
                end
                for _, Name in Names do
                    Dropdown:Remove(Name)
                end

                List = List or {}
                for _, Value in ipairs(List) do
                    Dropdown:Add(Value)
                end
            end

            Library:Connect(Items["Search"].Instance:GetPropertyChangedSignal("Text"), function()
                Library:Thread(function()
                    for Index, Value in Dropdown.Options do
                        local InputText = Items["Search"].Instance.Text
                        if InputText ~= "" then
                            if StringFind(StringLower(Value.Name), Library:EscapePattern(StringLower(InputText))) then
                                Value.Button.Instance.Visible = true
                                Value:Search(false)
                            else
                                Value:Search(true)
                                Value.Button.Instance.Visible = false
                            end
                        else
                            Value:Search(false)
                            Value.Button.Instance.Visible = true
                        end
                    end
                end)
            end)


            for Index, Value in Dropdown.Items do 
                Dropdown:Add(Value)
            end

            if Dropdown.Default then 
                Dropdown:Set(Dropdown.Default)
            end

            Library.SetFlags[Dropdown.Flag] = function(Value)
                Dropdown:Set(Value)
            end

            Dropdown.Section.Elements[#Dropdown.Section.Elements+1] = Dropdown
            Library:MarkSearch(Dropdown, Items["Listbox"].Instance, "", Dropdown.Items)
            return Dropdown
        end
    end

        Library.Sections.Divider = function(self, Label)
            local Items = {} do
                Items["Container"] = Instances:Create("Frame", {
                    Parent = self.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, Label and 22 or 12),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                if Label and Label ~= "" then
                    Instances:Create("UIListLayout", {
                        Parent = Items["Container"].Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDimNew(0, 9),
                    })

                    Items["LineRight"] = Instances:Create("Frame", {
                        Parent = Items["Container"].Instance,
                        LayoutOrder = 2,
                        Size = UDim2FromOffset(0, 1),
                        BorderSizePixel = 0,
                        ZIndex = 2,
                    })
                    Items["LineRight"]:AddToTheme({ BackgroundColor3 = "Outline" })
                    Instances:Create("UIFlexItem", {
                        Parent = Items["LineRight"].Instance,
                        FlexMode = Enum.UIFlexMode.Fill,
                    })

                    Items["Label"] = Instances:Create("TextLabel", {
                        Parent = Items["Container"].Instance,
                        LayoutOrder = 1,
                        FontFace = Library.Fonts.SemiBold,
                        Text = Label,
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2New(0, 0, 1, 0),
                        BackgroundTransparency = 1,
                        TextSize = IsMobile and 14 or 12,
                        ZIndex = 3,
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })
                    Items["Label"]:AddToTheme({ TextColor3 = "Accent" })
                else
                    Items["Line"] = Instances:Create("Frame", {
                        Parent = Items["Container"].Instance,
                        Name = "\0",
                        AnchorPoint = Vector2New(0, 0.5),
                        Position = UDim2New(0, 0, 0.5, 0),
                        Size = UDim2New(1, 0, 0, 1),
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        BackgroundColor3 = FromRGB(38, 36, 44)
                    })
                    Items["Line"]:AddToTheme({ BackgroundColor3 = "Outline" })
                end
            end

            local Divider = {
                Window = self.Window,
                Page = self.Page,
                Section = self,
                Items = Items
            }

            function Divider:SetVisibility(Bool)
                Items["Container"].Instance.Visible = Bool
            end

            function Divider:RefreshPosition(Bool)
            end

            self.Elements[#self.Elements + 1] = Divider
            Library:MarkSearch(Divider, Items["Container"].Instance, Label or "")
            return Divider
        end

Library.Sections.StatCard = function(self, Data)
            Data = Data or {}
            local Accent = Data.Accent or FromRGB(126, 196, 184)
            local Items = {}

            local column = self.Page and self.Page.ColumnsData and self.Page.ColumnsData[self.Side or 1]
            local columnInst = column and column.Instance
            if columnInst and not self._statHolder then
                local order = 0
                if self.Items.Section and self.Items.Section.Instance then
                    order = self.Items.Section.Instance.LayoutOrder
                end
                self._statHolder = Instances:Create("Frame", {
                    Parent = columnInst,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = order,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(255, 255, 255),
                })
                Instances:Create("UIListLayout", {
                    Parent = self._statHolder.Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                })
            end

            Items["Card"] = Instances:Create("Frame", {
                Parent = (self._statHolder and self._statHolder.Instance) or self.Items["Content"].Instance,
                Name = "\0",
                BackgroundColor3 = FromRGB(16, 18, 24),
                BorderSizePixel = 0,
                Size = UDim2New(1, 0, 0, 108),
                ClipsDescendants = true,
                ZIndex = 2,
            })

            Instances:Create("UICorner", {
                Parent = Items["Card"].Instance,
                Name = "\0",
                CornerRadius = UDimNew(0, 14),
            })

            Instances:Create("UIGradient", {
                Parent = Items["Card"].Instance,
                Name = "\0",
                Rotation = 118,
                Color = RGBSequence{
                    RGBSequenceKeypoint(0, FromRGB(24, 28, 36)),
                    RGBSequenceKeypoint(0.55, FromRGB(16, 18, 24)),
                    RGBSequenceKeypoint(1, Accent),
                },
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.08),
                    NumberSequenceKeypoint.new(0.72, 0.2),
                    NumberSequenceKeypoint.new(1, 0.72),
                }),
            })

            Instances:Create("UIStroke", {
                Parent = Items["Card"].Instance,
                Name = "\0",
                Color = Accent,
                Thickness = 1,
                Transparency = 0.55,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            })

            local watermark = Instances:Create("ImageLabel", {
                Parent = Items["Card"].Instance,
                Name = "\0",
                AnchorPoint = Vector2New(1, 0.5),
                BackgroundTransparency = 1,
                Position = UDim2New(1, -8, 0.5, 0),
                Size = UDim2New(0, 72, 0, 72),
                ImageTransparency = 0.78,
                ImageColor3 = Accent,
                ZIndex = 2,
            })
            Library:SetIcon(watermark.Instance, Data.Icon or "circle")

            Instances:Create("TextLabel", {
                Parent = Items["Card"].Instance,
                Name = "\0",
                BackgroundTransparency = 1,
                FontFace = Library.Font,
                Text = string.upper(tostring(Data.Name or "Stat")),
                TextSize = 11,
                TextColor3 = Accent,
                TextXAlignment = Enum.TextXAlignment.Left,
                Position = UDim2New(0, 16, 0, 14),
                Size = UDim2New(1, -96, 0, 16),
                ZIndex = 3,
            })

            Items["Value"] = Instances:Create("TextLabel", {
                Parent = Items["Card"].Instance,
                Name = "\0",
                BackgroundTransparency = 1,
                FontFace = Library.Font,
                Text = tostring(Data.Value or "0"),
                TextSize = 28,
                TextColor3 = FromRGB(248, 248, 252),
                TextXAlignment = Enum.TextXAlignment.Left,
                Position = UDim2New(0, 16, 0, 32),
                Size = UDim2New(1, -96, 0, 34),
                ZIndex = 3,
            })

            Instances:Create("TextLabel", {
                Parent = Items["Card"].Instance,
                Name = "\0",
                BackgroundTransparency = 1,
                FontFace = Library.Fonts.Light or Library.Font,
                Text = tostring(Data.Hint or ""),
                TextSize = 12,
                TextColor3 = FromRGB(168, 170, 184),
                TextXAlignment = Enum.TextXAlignment.Left,
                Position = UDim2New(0, 16, 0, 70),
                Size = UDim2New(1, -96, 0, 18),
                ZIndex = 3,
            })

            local meter = Instances:Create("Frame", {
                Parent = Items["Card"].Instance,
                Name = "\0",
                AnchorPoint = Vector2New(0, 1),
                BackgroundColor3 = Accent,
                BorderSizePixel = 0,
                Position = UDim2New(0, 16, 1, -8),
                Size = UDim2New(0.42, 0, 0, 2),
                ZIndex = 3,
            })
            Instances:Create("UICorner", {
                Parent = meter.Instance,
                Name = "\0",
                CornerRadius = UDimNew(1, 0),
            })

            local Card = {
                Section = self,
                Items = Items,
                IsStatCard = true,
            }

            function Card:Set(Value)
                Items["Value"].Instance.Text = tostring(Value)
            end

            function Card:SetVisibility(Bool)
                Items["Card"].Instance.Visible = Bool and true or false
            end

            function Card:RefreshPosition()
            end

            self.Elements[#self.Elements + 1] = Card
            local onlyCards = true
            for _, element in self.Elements do
                if not element.IsStatCard then
                    onlyCards = false
                    break
                end
            end
            if onlyCards and self.Items.Section and self.Items.Section.Instance then
                self.Items.Section.Instance.Visible = false
            end
            Library:MarkSearch(Card, Items["Card"].Instance, (Data.Name or "") .. " " .. (Data.Hint or ""))
            return Card
        end

    Library.CreateSettingsPage = function(self, Window, KeybindList, Options)
        Options = Options or {}
        local pageInfo = { Name = "UI Settings", Icon = "settings" }
        local Page = Window:Page(pageInfo)

        local UISection = Page:Section({Name = "Appearance", Icon = "palette", Side = 1}) do
            UISection:Label("Accent color"):Colorpicker({
                Flag = "AccentColor",
                Default = Library.Theme.Accent,
                Callback = function(Color)
                    if Library._suppressThemeUi or Library._applyingPalette then
                        return
                    end
                    Library.Theme.Accent = Color
                    Library:ChangeTheme("Accent", Color)
                end
            })

            UISection:Label("Accent gradient"):Colorpicker({
                Flag = "AccentGradientColor",
                Default = Library.Theme.AccentGradient,
                Callback = function(Color)
                    if Library._suppressThemeUi or Library._applyingPalette then
                        return
                    end
                    Library.Theme.AccentGradient = Color
                    Library:ChangeTheme("AccentGradient", Color)
                end
            })

            if not Options.HideThemeSelector then
                UISection:Dropdown({
                    Name = "Theme",
                    Flag = "LibraryTheme",
                    Items = Library:ListPaletteNames(),
                    Default = Library._themeName or "Default",
                    Search = true,
                    Size = 180,
                    OptionHolderSize = 200,
                    Callback = function(Value)
                        if Library._suppressThemeUi or Library._applyingPalette then
                            return
                        end
                        local Palette = Library.Palettes[Value]
                        if Palette then
                            Library:ApplyPalette(Palette, Value)
                        end
                    end
                })
            end

            UISection:Dropdown({
                Name = "Font family",
                Flag = "FontFamily",
                Default = Library.FontFamily or "Original",
                Items = Library.FontFamilyNames,
                Search = true,
                Tooltip = "Recommended: Builder Sans with Regular weight.",
                Callback = function(Value)
                    Library:SetFont(Value, Library.Flags.FontStyle or "Light")
                end
            })

            UISection:Dropdown({
                Name = "Font weight",
                Flag = "FontStyle",
                Default = "Light",
                Items = { "Thin", "ExtraLight", "Light", "Regular", "Medium", "SemiBold", "Bold", "ExtraBold" },
                Callback = function(Value)
                    Library:SetFont(Library.FontFamily or "Original", Value)
                end
            })

            UISection:Slider({
                Name = "Background Transparency",
                Default = 0.12,
                Decimals = 0.01,
                Max = 1,
                Min = 0,
                Suffix = "%",
                Flag = "BackgroundTransparency",
                Callback = function(Value)
                    Window:SetTransparency(Value)
                end
            })

            UISection:Slider({
                Name = "DPI Scale",
                Flag = "DPIScale",
                Min = 50,
                Max = 200,
                Default = 100,
                Suffix = "%",
                Callback = function(Value)
                    Library:SetDPIScale(Value)
                end
            })

            task.defer(function()
                pcall(function()
                    Library:SetDPIScale(Library.Flags.DPIScale or 100)
                end)
            end)

            UISection:Divider()

            UISection:Toggle({
                Name = "Show Floating Toggle Button",
                Flag = "FloatingButtonVisible",
                Default = true,
                Tooltip = IsMobile and "Shows the round logo while the hub is open. It always stays available when minimized."
                    or "Shows the round logo button used to open or close the UI.",
                Callback = function()
                    Window:UpdateFloatingButton()
                end
            })

            UISection:Toggle({
                Name = "Anonymous Mode",
                Flag = "AnonymousMode",
                Default = false,
                Tooltip = "Hides your name and avatar. Shows an incognito icon instead.",
                Callback = function(v)
                    Library:SetAnonymous(v)
                end
            })

            UISection:Toggle({
                Name = "Custom Cursor",
                Flag = "CustomCursorEnabled",
                Default = false,
                Tooltip = "Replaces the default cursor with a themed blue cursor.",
                Callback = function(v)
                    Library:SetCustomCursor(v)
                end
            })

            UISection:Toggle({
                Name = "Show keybind rows",
                Flag = "ShowKeybindRows",
                Default = not IsMobile,
                Tooltip = "Shows per-feature keybind rows. Off by default on touch devices.",
                Callback = function(v)
                    Library:SetKeybindRowsVisible(v)
                end
            })

            task.defer(function()
                pcall(function()
                    Library:SetAnonymous(Library.Flags.AnonymousMode == true)
                    if Library.Flags.CustomCursorEnabled then
                        Library:SetCustomCursor(true)
                    end
                    Window:UpdateFloatingButton()
                    Library:SetKeybindRowsVisible(Library.Flags.ShowKeybindRows ~= false)
                end)
            end)
        end

        if not IsMobile then
            local KeybindSection = Page:Section({Name = "Keybinds", Icon = "keyboard", Side = 1}) do
                if KeybindList and KeybindList.SetVisibility then
                    KeybindSection:Toggle({
                        Name = "Show Keybinds List",
                        Flag = "KeybindListVisible",
                        Default = true,
                        Tooltip = "Shows or hides the draggable keybind list window.",
                        Callback = function(v)
                            KeybindList:SetVisibility(v)
                        end
                    })
                end
                KeybindSection:Keybind({
                    Name = "Toggle UI",
                    Flag = "MenuBind",
                    Default = Enum.KeyCode.RightControl,
                    Callback = function()
                        local now = tick()
                        if Library._lastMenuToggleAt and (now - Library._lastMenuToggleAt) < 0.2 then
                            return
                        end
                        Library._lastMenuToggleAt = now
                        Window:SetOpen(not Window.IsOpen)
                    end
                })
            end
        end

        local ConfigsSection = Page:Section({Name = "Configs", Side = 2, LayoutOrder = 5}) do
            local ConfigName
            local ConfigSelected

            local function Notify(Title, Description)
                Library:Notification({
                    Title = Title,
                    Description = Description,
                    Duration = 2.5,
                    Icon = "97594400820219",
                })
            end

            local function CleanName(Value)
                Value = tostring(Value or ""):gsub("^%s+", ""):gsub("%s+$", "")
                if Value == "" or Value:find("[/\\]") or Value:find("%.%.") then
                    return nil
                end
                return Value
            end

            local function SelectedName()
                local Pick = ConfigSelected
                if (not Pick or Pick == "") and Library.Flags then
                    Pick = Library.Flags.ConfigsList
                end
                if type(Pick) == "table" then
                    Pick = Pick[1]
                end
                return CleanName(Pick)
            end

            local function TypedName()
                local Raw = Library.Flags and Library.Flags.ConfigsName
                if not Raw or Raw == "" then
                    Raw = ConfigName
                end
                return CleanName(Raw)
            end

            local function WriteConfig(Name)
                local FileName = Library:ConfigDisplayToFile(Name)
                if not FileName then
                    return false, "Type a config name first"
                end
                local Payload = Library:GetConfig()
                if type(Payload) ~= "string" then
                    return false, "Could not encode config"
                end
                local Ok, Err = pcall(function()
                    if not isfolder(Library.Folders.Configs) then
                        makefolder(Library.Folders.Configs)
                    end
                    writefile(Library.Folders.Configs .. "/" .. FileName, Payload)
                end)
                if not Ok then
                    return false, tostring(Err)
                end
                return true
            end

            local ConfigsDropdown = ConfigsSection:Listbox({
                Flag = "ConfigsList",
                Items = {},
                Multi = false,
                Callback = function(Value)
                    ConfigSelected = Value
                end
            })

            ConfigsSection:Textbox({
                Flag = "ConfigsName",
                Placeholder = "Config name...",
                Numeric = false,
                Finished = false,
                Callback = function(Value)
                    ConfigName = Value
                end
            })

            ConfigsSection:Button({
                Name = "Create",
                Callback = function()
                    local Name = TypedName()
                    if not Name then
                        Notify("Configs", "Type a config name first")
                        return
                    end
                    local Ok, Err = WriteConfig(Name)
                    if Ok then
                        Library:RefreshConfigsList(ConfigsDropdown)
                        Notify("Configs", "Saved \"" .. Name .. "\"")
                    else
                        Notify("Configs", tostring(Err))
                    end
                end
            })

            ConfigsSection:Button({
                Name = "Delete",
                Callback = function()
                    local Name = SelectedName()
                    if not Name then
                        Notify("Configs", "Select a config first")
                        return
                    end
                    pcall(function()
                        Library:DeleteConfig(Name)
                    end)
                    ConfigSelected = nil
                    Library:RefreshConfigsList(ConfigsDropdown)
                    Notify("Configs", "Deleted \"" .. Name .. "\"")
                end
            })

            ConfigsSection:Button({
                Name = "Load",
                Callback = function()
                    local Name = SelectedName()
                    if not Name then
                        Notify("Configs", "Select a config first")
                        return
                    end
                    local FileName = Library:ConfigDisplayToFile(Name)
                    local Path = Library.Folders.Configs .. "/" .. FileName
                    local OkRead, Raw = pcall(function()
                        if not isfile(Path) then
                            return nil
                        end
                        return readfile(Path)
                    end)
                    if not OkRead or type(Raw) ~= "string" then
                        Notify("Configs", "Config not found")
                        return
                    end
                    local Ok, Err = Library:LoadConfig(Raw)
                    if Ok then
                        Notify("Configs", "Loaded \"" .. Name .. "\"")
                    else
                        Notify("Configs", tostring(Err))
                    end
                end
            })

            ConfigsSection:Button({
                Name = "Save",
                Callback = function()
                    local Name = SelectedName() or TypedName()
                    if not Name then
                        Notify("Configs", "Select a config or type a name")
                        return
                    end
                    local Ok, Err = WriteConfig(Name)
                    if Ok then
                        Library:RefreshConfigsList(ConfigsDropdown)
                        Notify("Configs", "Saved \"" .. Name .. "\"")
                    else
                        Notify("Configs", tostring(Err))
                    end
                end
            })

            ConfigsSection:Button({
                Name = "Refresh",
                Callback = function()
                    Library:RefreshConfigsList(ConfigsDropdown)
                end
            })

            task.defer(function()
                Library:RefreshConfigsList(ConfigsDropdown)
            end)
        end

        return Page
    end

    Library.SetDPIScale = function(self, Scale)
        local factor = math.clamp((Scale or 100) / 100, 0.5, 2)
        local window = self.MainWindow
        if window and window.SetMobileDPIScale then
            window:SetMobileDPIScale(factor)
            return
        end
        local frame = self.MainFrame and self.MainFrame.Instance
        if not frame or not frame.Parent then return end
        local scale = frame:FindFirstChildOfClass("UIScale")
        if not scale then scale = InstanceNew("UIScale", frame) end
        local sizeChange = frame.AbsoluteSize * (1 - factor / scale.Scale)
        local offset = sizeChange * (Vector2New(0.5, 0.5) - frame.AnchorPoint)
        frame.Position += UDim2FromOffset(offset.X, offset.Y)
        scale.Scale = factor
    end

    do
        local cursorScreen = Instance.new("ScreenGui")
        cursorScreen.Name = "\0MentalityCursor"
        cursorScreen.IgnoreGuiInset = true
        cursorScreen.DisplayOrder = 2147483647
        cursorScreen.ZIndexBehavior = Enum.ZIndexBehavior.Global
        cursorScreen.ResetOnSpawn = false
        cursorScreen.Enabled = false
        cursorScreen.Parent = gethui()
        Library.CursorScreenGui = cursorScreen

        local cursorRoot = Instance.new("Frame")
        cursorRoot.Name = "\0"
        cursorRoot.BackgroundTransparency = 1
        cursorRoot.BorderSizePixel = 0
        cursorRoot.Size = UDim2New(0, 20, 0, 20)
        cursorRoot.ZIndex = 2147483647
        cursorRoot.Visible = false
        cursorRoot.Parent = cursorScreen

        local img = Instance.new("ImageLabel")
        img.Name = "\0"
        img.BackgroundTransparency = 1
        img.Size = UDim2New(1, 0, 1, 0)
        img.BorderSizePixel = 0
        img.Image = "rbxassetid://132511743665753"
        img.ImageColor3 = FromRGB(90, 165, 255)
        img.ScaleType = Enum.ScaleType.Fit
        img.Rotation = -90
        img.AnchorPoint = Vector2New(0, 0)
        img.Position = UDim2New(0, 0, 0, 0)
        img.Parent = cursorRoot

        local CursorConn = RunService.RenderStepped:Connect(function()
            if not cursorRoot.Visible then return end
            local loc = UserInputService:GetMouseLocation()
            local ox, oy = 2, 2
            cursorRoot.Position = UDim2New(0, loc.X - ox, 0, loc.Y - oy)
        end)

        Library.CursorGui = cursorRoot
        Library.CursorConn = CursorConn

        Library.SetCustomCursor = function(self, enabled)
            local on = enabled == true
            cursorRoot.Visible = on
            cursorScreen.Enabled = on
            pcall(function()
                if on then
                    if self._mouseIconBeforeCursor == nil then self._mouseIconBeforeCursor = UserInputService.MouseIconEnabled end
                    UserInputService.MouseIconEnabled = false
                elseif self._mouseIconBeforeCursor ~= nil then
                    UserInputService.MouseIconEnabled = self._mouseIconBeforeCursor
                    self._mouseIconBeforeCursor = nil
                end
            end)
        end
    end
end

getgenv().Library = Library
return Library

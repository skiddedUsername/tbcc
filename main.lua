-- Load the UI library + Icon library
local Starlight = loadstring(game:HttpGet("https://raw.githubusercontent.com/Nebula-Softworks/Starlight-Interface-Suite/master/Source.lua"))()
local NebulaIcons = loadstring(game:HttpGet("https://raw.githubusercontent.com/Nebula-Softworks/Nebula-Icon-Library/master/Loader.lua"))()

-- Create a window
local Window = Starlight:CreateWindow({
    Name = "Example UI",
    Subtitle = "Starlight Demo",
    Icon = 123456789, -- replace with a Roblox asset ID you want to show
    LoadingSettings = {
        Title = "Loading UI...",
        Subtitle = "Please wait"
    }
})

-- Make a tab section (collections of tabs)
local TabSection = Window:CreateTabSection("Main Section")

-- Create one tab in the section
local Tab = TabSection:CreateTab({
    Name = "Main Tab",
    Icon = NebulaIcons:GetIcon("view_in_ar", "Material"),
    Columns = 2
}, "TAB1")

-- Create a groupbox inside the tab
local Groupbox = Tab:CreateGroupbox({
    Name = "Controls",
    Column = 1
}, "GROUP1")

-- Add a Button
local Button = Groupbox:CreateButton({
    Name = "Print Hello",
    Icon = NebulaIcons:GetIcon("check", "Material"),
    Tooltip = "Click to print!",
    Callback = function()
        print("Hello from Starlight!")
    end
}, "BTN1")

-- Add a Toggle
local Toggle = Groupbox:CreateToggle({
    Name = "Toggle Example",
    CurrentValue = false,
    Style = 1,
    Callback = function(value)
        print("Toggle is now:", value)
    end
}, "TOG1")

-- Add a Slider
local Slider = Groupbox:CreateSlider({
    Name = "Example Slider",
    Icon = NebulaIcons:GetIcon("bar-chart", "Lucide"),
    Range = {0, 100},
    Increment = 1,
    Callback = function(val)
        print("Slider Value:", val)
    end
}, "SLIDE1")

-- Extra example Input
local Input = Groupbox:CreateInput({
    Name = "Input Box",
    Icon = NebulaIcons:GetIcon("text-cursor-input", "Lucide"),
    CurrentValue = "",
    PlaceholderText = "Type something!",
    Callback = function(text)
        print("Input text:", text)
    end
}, "INP1")

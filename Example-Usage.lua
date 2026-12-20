local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/kittenmilkx/Crusty-UI-Library/main/code/library.lua"))()

local Window = Library:CreateWindow({
    Name = "Example",
    Title = "Example UI",
    Subtitle = "Version 1.0.0",
    Size = UDim2.new(0, 450, 0, 350),
    ToggleKeybind = Enum.KeyCode.RightShift,
    ShowFPSandPing = true,
    UIDraggable = true,
    PreventMultiple = true,
    FolderName = "ExampleConfigs",
    AutoSave = true
})

if not Window then return end

local Main = Window:CreateTab("Main", "home")

Main:AddSection("General", "layers")

Main:AddButton("Button", function()
    print("Clicked!")
end)

Main:AddToggle("Toggle", false, function(Value)
    print(Value)
end)

Main:AddInput("Input", "Enter text...", function(Value)
    print(Value)
end)

Main:AddDropdown("Dropdown", {"Option 1", "Option 2"}, "Option 1", function(Value)
    print(Value)
end)

Window:Notify({
    Title = "Success",
    Message = "Library loaded!",
    Duration = 5
})

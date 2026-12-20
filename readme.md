# Crusty UI Library

**Made by Platin**

A lightweight Luau UI library for Roblox with animated controls, built-in Lucide icon mappings, notifications, and JSON configuration support.

## Preview
<p align="center">
  <img width="500" alt="Crusty UI Preview" src="https://github.com/user-attachments/assets/daa6dc81-4a37-4090-b5eb-6a56147487b4" />
</p>

## Features

- Windows, tabs, and sections
- Buttons, toggles, text inputs, and dropdowns
- Built-in Lucide icon mappings (no external icon script required)
- Draggable windows and customizable visibility keybind
- Optional FPS and ping display
- Animated notifications
- JSON configuration and optional automatic saving
- Unique UI instance names using GUIDs

## Example Usage

The library is available at [`code/library.lua`](code/library.lua). Review the source before loading it. In a compatible client environment that supports HTTP fetching and dynamic Luau execution:

```lua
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
local Settings = Window:CreateTab("Settings", "settings")

Main:AddSection("General", "layers")

Main:AddButton("Test Button", function()
    Window:Notify({
        Title = "Success",
        Message = "Button clicked!",
        Duration = 3
    })
end)

Main:AddToggle("Example Toggle", false, function(Value)
    print("Toggle:", Value)
end)

Main:AddInput("Example Input", "Enter text...", function(Value)
    print("Input:", Value)
end)

Main:AddDropdown("Select Mode", {"Normal", "Advanced", "Custom"}, "Normal", function(Value)
    print("Selected:", Value)
end)

Settings:AddSection("Configuration", "settings")

Settings:AddButton("Save Config", function()
    print("Saved:", Window:SaveConfig())
end)

Settings:AddButton("Destroy UI", function()
    Window:Destroy()
end)

Window:Notify({
    Title = "Loaded",
    Message = "UI successfully loaded!",
    Duration = 5
})
```

## Documentation

### Create a window

```lua
local Window = Library:CreateWindow({
    Name = "Example",
    Title = "Example UI",
    Subtitle = "Welcome"
})
```

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `Name` | string | `""` | Logical window name and configuration filename |
| `Title` | string | `""` | Main title |
| `Subtitle` | string | `""` | Secondary title |
| `Size` | UDim2 | `UDim2.new(0, 380, 0, 320)` | Window dimensions |
| `ToggleKeybind` | Enum.KeyCode | `RightShift` | Visibility hotkey |
| `ShowFPSandPing` | boolean | `false` | Show performance information |
| `UIDraggable` | boolean | `true` | Enable dragging |
| `PreventMultiple` | boolean | `false` | Prevent windows with the same logical name |
| `FolderName` | string | `nil` | Configuration directory |
| `AutoSave` | boolean | `false` | Save control values automatically |

Use a nonempty, unique `Name` when enabling `PreventMultiple`. `CreateWindow` can return `nil` if a matching window already exists.

### Tabs and sections

```lua
local Main = Window:CreateTab("Main", "home")
Main:AddSection("General", "layers")
```

Icons are optional. Use names from the built-in `Icons` table, such as `home`, `settings`, `layers`, `user`, `info`, and `check`, without the `lucide-` prefix.

### Button

```lua
Main:AddButton("Click Me", function()
    print("Clicked!")
end)
```

### Toggle

```lua
local Toggle = Main:AddToggle("Enable Option", false, function(Value)
    print(Value)
end)

Toggle.SetValue(true)
print(Toggle.GetValue())
```

### Input

```lua
local Input = Main:AddInput("Message", "Type here...", function(Value)
    print(Value)
end)

Input.SetValue("Hello")
print(Input.GetValue())
```

The input callback runs when the text box loses focus.

### Dropdown

```lua
local Dropdown = Main:AddDropdown("Mode", {"A", "B", "C"}, "A", function(Value)
    print(Value)
end)

Dropdown.SetValue("B")
print(Dropdown.GetValue())
```

Use dot notation for `SetValue` and `GetValue`. Programmatic setters update the control and configuration value but do not directly invoke the user callback.

### Alternative control API

```lua
Main:CreateButton({
    Name = "Click Me",
    Callback = function()
        print("Clicked!")
    end
})

Main:CreateToggle({
    Name = "Enable Option",
    Default = false,
    Callback = function(Value)
        print(Value)
    end
})

Main:CreateInput({
    Name = "Message",
    Placeholder = "Type here...",
    Callback = function(Value)
        print(Value)
    end
})

Main:CreateDropdown({
    Name = "Mode",
    Options = {"A", "B", "C"},
    Default = "A",
    Callback = function(Value)
        print(Value)
    end
})
```

`CreateSection` is also an alias for `AddSection`.

### Notifications

```lua
Window:Notify({
    Title = "Notification",
    Message = "Hello world!",
    Duration = 3
})
```

`Content` is accepted as an alternative to `Message`.

### Configuration

To enable automatic saving, specify a nonempty `Name` and `FolderName`, and set `AutoSave = true` when creating a window.

```lua
Window:SetConfigFolder("ExampleConfigs")
Window:EnableAutoSave(true)

Window:SetConfigValue("CustomOption", true)
print(Window:GetConfigValue("CustomOption", false))

print(Window:SaveConfig())
print(Window:LoadConfig())
```

Configurations use `<FolderName>/<Name>.json`. `SaveConfig()` and `LoadConfig()` return a boolean indicating success. `LoadConfig()` updates the configuration table; it does not automatically refresh controls that already exist. Use unique control names within each tab to avoid configuration key collisions.

### Destroy the UI

```lua
Window:Destroy()
```

## Compatibility

The current implementation targets a client environment with access to `CoreGui`. Configuration persistence uses nonstandard filesystem functions, and the Discord embed component uses a nonstandard clipboard function. This is not a drop-in Roblox Studio ModuleScript. For normal Roblox experience development, adapt the UI parent to `PlayerGui` and use supported Roblox APIs for persistence.

The raw GitHub URL points to the mutable `main` branch. Review the source or pin a reviewed commit before executing remote code. The icon mappings are local to the library; Roblox still serves the image assets.

## Credits

- **Made by Platin** — Crusty UI Library

Icon mappings are based on the [Fluent](https://github.com/dawid-scripts/Fluent) icon table and [Lucide](https://lucide.dev/) icons. Preserve applicable upstream license and attribution notices when redistributing.

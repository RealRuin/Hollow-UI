local library = {}
function library:CreateWindow(options)
    if gethui() and gethui():FindFirstChild("HollowUI") then
        error("You already have a window open",2)
    elseif game:GetService("CoreGui") and game:GetService("CoreGui"):FindFirstChild("HollowUI") then
        error("You already have a window open",2)
    end
    if type(options) ~= "table" then
        error("Table expected, got " .. type(options),2)
    end
    if type(options.Name) ~= nil and type(options.Name) ~= "string" then
        error("String expected, got " .. type(options.Name),2)
    end
    local folder = Instance.new("Folder")
    folder.Name = "HollowUI"
    if gethui() then
        folder.Parent = gethui()
    else
        folder.Parent = game:GetService("CoreGui")
    end
    local main = Instance.new("Frame")
    main.Name = "Topbar"
    main.Size = UDim2.new(0,450,0,500)
    main.Position = UDim2.new(0.5,-200,0.5,-250)
    main.BackgroundColor3 = Color3.fromRGB(30,30,30)
    main.BorderSizePixel = 0
    main.Active = true
    main.Selectable = true
    main.Draggable = true
    Instance.new("UICorner",main).CornerRadius = UDim.new(0,20)
    main.Parent = folder
    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(0,430,0,25)
    title.Position = UDim2.new(0,10,0,10)
    title.BackgroundColor3 = Color3.fromRGB(40,40,40)
    title.BorderSizePixel = 0
    title.Text = " " .. options.Name or " Hollow"
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextSize = 16
    title.Font = Enum.Font.Code
    title.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner",title).CornerRadius = UDim.new(0,20)
    title.Parent = main
end
function library:Unload()
    if gethui() and gethui():FindFirstChild("HollowUI") then
        gethui().HollowUI:Destroy()
    elseif game:GetService("CoreGui") and game:GetService("CoreGui"):FindFirstChild("HollowUI") then
        game:GetService("CoreGui").HollowUI:Destroy()
    end
end
return library

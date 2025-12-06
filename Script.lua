-- Simple Reset GUI | Made by @L3KKX

local UIS=game:GetService("UserInputService");local PS=game:GetService("Players");local LP=PS.LocalPlayer;local brand="Made by @L3KKX"
local gui=Instance.new("ScreenGui",game:GetService("CoreGui"));gui.Name="SimpleResetGUI"
local function corner(o,r)local c=Instance.new("UICorner",o)c.CornerRadius=UDim.new(0,r)end
local cfg="SimpleReset_L3KKX_Config.txt"
local themes={["Neon Purple"]=Color3.fromRGB(140,0,255),["Neo Blue"]=Color3.fromRGB(0,170,255),["Matrix Green"]=Color3.fromRGB(0,200,0),["Carbon Black"]=Color3.fromRGB(20,20,20),["Red Inferno"]=Color3.fromRGB(200,0,0)}
local theme="Carbon Black";local resetKey=Enum.KeyCode.R;local toggleKey=Enum.KeyCode.RightControl
local frame=Instance.new("Frame",gui)frame.Size=UDim2.new(0,310,0,190)frame.Position=UDim2.new(0.35,0,0.35,0)frame.BackgroundColor3=themes[theme]frame.BorderSizePixel=1 frame.BorderColor3=Color3.new(0,0,0)corner(frame,12)
local drag=false local dragPos local framePos
frame.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 then drag=true dragPos=i.Position framePos=frame.Position i.Changed:Connect(function()if i.UserInputState==Enum.UserInputState.End then drag=false end end)end end)
UIS.InputChanged:Connect(function(i)if drag and i.UserInputType==Enum.UserInputType.MouseMovement then local d=i.Position-dragPos frame.Position=UDim2.new(framePos.X.Scale,framePos.X.Offset+d.X,framePos.Y.Scale,framePos.Y.Offset+d.Y)end end)
local font=Enum.Font.GothamBold
local title=Instance.new("TextLabel",frame)title.Size=UDim2.new(1,0,0,30)title.Text="Simple Reset"title.Font=font title.TextScaled=true title.TextColor3=Color3.new(1,1,1)title.BackgroundTransparency=1
local setBtn=Instance.new("TextButton",frame)setBtn.Size=UDim2.new(0,24,0,24)setBtn.Position=UDim2.new(1,-28,0,4)setBtn.Text="⚙"setBtn.Font=font setBtn.TextScaled=true setBtn.TextColor3=Color3.new(1,1,1)setBtn.BackgroundColor3=Color3.fromRGB(45,45,45)corner(setBtn,8)
local wm=Instance.new("TextLabel",frame)wm.Size=UDim2.new(1,0,0,20)wm.Position=UDim2.new(0,0,0,170)wm.Text=brand wm.Font=font wm.TextScaled=true wm.TextColor3=Color3.new(1,1,1)wm.BackgroundTransparency=1
for i=1,3 do local g=Instance.new("TextLabel",frame)g.Size=UDim2.new(0,0,0,0)g.Text=brand g.Visible=false g.Name="wmG"..i end
local keyTxt=Instance.new("TextLabel",frame)keyTxt.Size=UDim2.new(1,0,0,26)keyTxt.Position=UDim2.new(0,0,0,40)keyTxt.Text="Reset Key: R"keyTxt.Font=font keyTxt.TextScaled=true keyTxt.TextColor3=Color3.new(1,1,1)keyTxt.BackgroundTransparency=1
local box=Instance.new("TextBox",frame)box.Size=UDim2.new(0,50,0,50)box.Position=UDim2.new(0.5,-25,0,80)box.PlaceholderText="Key"box.Text=""box.PlaceholderColor3=Color3.new(1,1,1)box.TextColor3=Color3.new(1,1,1)box.BackgroundColor3=Color3.fromRGB(50,50,50)box.Font=font box.TextScaled=true corner(box,10)
local toggleTxt=Instance.new("TextLabel",frame)toggleTxt.Size=UDim2.new(1,0,0,18)toggleTxt.Position=UDim2.new(0,0,0,140)toggleTxt.Text="Toggle GUI: RightControl"toggleTxt.Font=Enum.Font.Gotham toggleTxt.TextScaled=true toggleTxt.TextColor3=Color3.fromRGB(200,200,200)toggleTxt.BackgroundTransparency=1
local setFrame=Instance.new("Frame",frame)setFrame.Size=UDim2.new(0,140,0,120)setFrame.Position=UDim2.new(1,-150,0,40)setFrame.BackgroundColor3=Color3.fromRGB(25,25,25)setFrame.BorderSizePixel=1 setFrame.BorderColor3=Color3.new(0,0,0)setFrame.Visible=false corner(setFrame,10)
local st=Instance.new("TextLabel",setFrame)st.Size=UDim2.new(1,0,0,20)st.Position=UDim2.new(0,0,0,4)st.Text="Settings"st.Font=font st.TextScaled=true st.TextColor3=Color3.new(1,1,1)st.BackgroundTransparency=1
local thTxt=Instance.new("TextLabel",setFrame)thTxt.Size=UDim2.new(1,0,0,16)thTxt.Position=UDim2.new(0,0,0,26)thTxt.Text="Theme:"thTxt.Font=Enum.Font.Gotham thTxt.TextScaled=true thTxt.TextColor3=Color3.new(1,1,1)thTxt.BackgroundTransparency=1
local order={"Neon Purple","Neo Blue","Matrix Green","Carbon Black","Red Inferno"}local thBtns={}
local function apply(t)if themes[t]then theme=t frame.BackgroundColor3=themes[t]end end
local function mark(t)for n,b in pairs(thBtns)do b.BackgroundColor3=(n==t)and Color3.fromRGB(70,70,70)or Color3.fromRGB(40,40,40)end end
local function save()if writefile then writefile(cfg,"theme="..theme.."\nresetKey="..resetKey.Name.."\nwm="..brand)end end
local function load()if readfile and isfile and isfile(cfg)then for k,v in readfile(cfg):gmatch("([^=]+)=([^\n]+)")do if k=="theme"and themes[v]then apply(v) elseif k=="resetKey"and Enum.KeyCode[v]then resetKey=Enum.KeyCode[v] keyTxt.Text="Reset Key: "..v end end mark(theme)end end
for i,n in ipairs(order)do local b=Instance.new("TextButton",setFrame)b.Size=UDim2.new(1,-10,0,16)b.Position=UDim2.new(0,5,0,26+i*18)b.Text=n b.Font=Enum.Font.Gotham b.TextScaled=true b.TextColor3=Color3.new(1,1,1)b.BackgroundColor3=Color3.fromRGB(40,40,40)corner(b,6)thBtns[n]=b b.MouseButton1Click:Connect(function()apply(n)mark(n)save()end)end
local sp={ALT=Enum.KeyCode.LeftAlt,RIGHTALT=Enum.KeyCode.RightAlt,CTRL=Enum.KeyCode.LeftControl,RIGHTCTRL=Enum.KeyCode.RightControl,SHIFT=Enum.KeyCode.LeftShift,RIGHTSHIFT=Enum.KeyCode.RightShift}
local function alpha(a)frame.BackgroundTransparency=a for _,o in ipairs(frame:GetDescendants())do if o:IsA("TextLabel")or o:IsA("TextButton")or o:IsA("TextBox")then o.TextTransparency=a elseif o:IsA("Frame")then o.BackgroundTransparency=a end end end
local function fadeOut()for i=0,1,0.1 do alpha(i)task.wait(0.03)end gui.Enabled=false end
local function fadeIn()gui.Enabled=true for i=1,0,-0.1 do alpha(i)task.wait(0.03)end end
setBtn.MouseButton1Click:Connect(function()setFrame.Visible=not setFrame.Visible end)
UIS.InputBegan:Connect(function(i,g)if g then return end if i.KeyCode==resetKey and LP.Character then LP.Character:BreakJoints()end if i.KeyCode==toggleKey then if gui.Enabled then fadeOut()else fadeIn()end end end)
box:GetPropertyChangedSignal("Text"):Connect(function()local t=box.Text:upper()if #t>1 and not sp[t]then box.Text=t:sub(1,1)t=box.Text end if sp[t]then resetKey=sp[t] keyTxt.Text="Reset Key: "..t save()elseif #t==1 and Enum.KeyCode[t]then resetKey=Enum.KeyCode[t] keyTxt.Text="Reset Key: "..t save()end end)
alpha(0)load()
task.spawn(function()while task.wait(1.5)do if not wm or not wm.Parent then local n=Instance.new("TextLabel",frame)n.Size=UDim2.new(1,0,0,20)n.Position=UDim2.new(0,0,0,170)n.Text=brand n.Font=font n.TextScaled=true n.TextColor3=Color3.new(1,1,1)n.BackgroundTransparency=1 wm=n end end end)

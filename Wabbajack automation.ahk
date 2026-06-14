#NoEnv
#Persistent
CoordMode, Pixel
CoordMode, Mouse

; Put your button screenshots in this folder, or change this path to your own button image folder.
ImageFolder := A_ScriptDir . "\buttons"
ImageFiles := LoadImageFiles(ImageFolder)
ImageVariation := 20
ScanCount := 0

if (ImageFiles.Length() = 0)
{
    MsgBox, 16, Wabbajack automation, No image files found in:`n%ImageFolder%
    ExitApp
}

; Define your home position (mine is near edge of screen). The cursor will return after clicking, which matters because otherwise the next button may be the wrong colour and not be detected.
HomeX := 50      ; distance from left
HomeY := A_ScreenHeight - 50   ; distance from bottom

Loop
{
    ScanCount++
    FoundImage := false
    SearchError := ""

    ; Look for any image in the folder
    for Index, ImageInfo in ImageFiles
    {
        ImagePath := ImageInfo.Path
        ImageSearchOptions := "*" . ImageVariation . " " . ImagePath
        ImageSearch, FoundX, FoundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %ImageSearchOptions%
        if (ErrorLevel = 0)  ; found
        {
            FoundImage := ImageInfo
            break
        }
        else if (ErrorLevel = 2)
        {
            SearchError := ImagePath
            break
        }
    }

    if (FoundImage)
    {
        ClickX := FoundX + (FoundImage.Width // 2)
        ClickY := FoundY + (FoundImage.Height // 2)
        ShowStatus("Matched " . FoundImage.Name . " at " . ClickX . "," . ClickY)
        MouseClick, left, %ClickX%, %ClickY%
        Sleep, 500
        GoHome()
    }
    else if (SearchError != "")
    {
        ShowStatus("ImageSearch error: " . SearchError)
        Sleep, 1000
    }
    else
    {
        ShowStatus("Searching " . ImageFiles.Length() . " images, no match. Scan " . ScanCount)
        Sleep, 500
    }
}
return

LoadImageFiles(ImageFolder)
{
    ImageFiles := []
    Loop, Files, %ImageFolder%\*.*, F
    {
        if A_LoopFileExt in bmp,gif,jpg,jpeg,png,tif,tiff,ico
        {
            if (GetImageSize(A_LoopFileFullPath, ImageWidth, ImageHeight))
                ImageFiles.Push({Path: A_LoopFileFullPath, Name: A_LoopFileName, Width: ImageWidth, Height: ImageHeight})
        }
    }
    return ImageFiles
}

GetImageSize(ImagePath, ByRef ImageWidth, ByRef ImageHeight)
{
    ImageWidth := 0
    ImageHeight := 0
    hImage := LoadPicture(ImagePath, "", ImageType)
    if (!hImage)
        return false

    if (ImageType = 1)
    {
        Result := GetIconSize(hImage, ImageWidth, ImageHeight)
        DllCall("DestroyIcon", "Ptr", hImage)
        return Result
    }

    Result := GetBitmapSize(hImage, ImageWidth, ImageHeight)
    DllCall("DeleteObject", "Ptr", hImage)
    return Result
}

GetIconSize(hIcon, ByRef ImageWidth, ByRef ImageHeight)
{
    VarSetCapacity(IconInfo, A_PtrSize = 8 ? 32 : 20, 0)
    if !DllCall("GetIconInfo", "Ptr", hIcon, "Ptr", &IconInfo)
        return false

    hbmColor := NumGet(IconInfo, A_PtrSize = 8 ? 16 : 12, "Ptr")
    hbmMask := NumGet(IconInfo, A_PtrSize = 8 ? 24 : 16, "Ptr")
    hBitmap := hbmColor ? hbmColor : hbmMask
    Result := GetBitmapSize(hBitmap, ImageWidth, ImageHeight)

    if (hbmColor)
        DllCall("DeleteObject", "Ptr", hbmColor)
    if (hbmMask)
        DllCall("DeleteObject", "Ptr", hbmMask)

    return Result
}

GetBitmapSize(hBitmap, ByRef ImageWidth, ByRef ImageHeight)
{
    VarSetCapacity(BitmapInfo, A_PtrSize = 8 ? 32 : 24, 0)
    if !DllCall("GetObject", "Ptr", hBitmap, "Int", VarSetCapacity(BitmapInfo), "Ptr", &BitmapInfo)
        return false

    ImageWidth := NumGet(BitmapInfo, 4, "Int")
    ImageHeight := NumGet(BitmapInfo, 8, "Int")
    return (ImageWidth > 0 && ImageHeight > 0)
}

GoHome()
{
    global HomeX, HomeY
    MouseMove, HomeX, HomeY, 10  ; "10" = smooth movement speed (higher = slower)
}

ShowStatus(StatusText)
{
    ToolTip, %StatusText%, 20, 20
}

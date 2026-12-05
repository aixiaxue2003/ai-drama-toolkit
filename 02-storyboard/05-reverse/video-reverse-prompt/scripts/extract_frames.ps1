# 视频逆向提示词 · 抽帧脚本（Windows / PowerShell 7）
# 用法：pwsh -File extract_frames.ps1 -Path "D:\...\a.mp4" -Fps 1 -Scale 960
# 输出：控制台打印片源 meta + 抽帧数量；帧图落在 -OutDir（默认 <视频同目录>\frames_<fps>fps）

param(
  [Parameter(Mandatory = $true)][string]$Path,
  [double]$Fps = 1,
  [string]$OutDir = "",
  [int]$Scale = 960,
  [int]$MaxFrames = 0,
  [string]$Start = "",
  [string]$End = ""
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $Path)) { throw "片源不存在: $Path" }

function Resolve-Tool([string]$name) {
  $c = Get-Command $name -ErrorAction SilentlyContinue
  if ($c) { return $c.Source }
  $candidates = @(
    (Join-Path $env:USERPROFILE ".workbuddy\bin\ffmpeg8\$name.exe"),
    (Join-Path $env:USERPROFILE "bin\ffmpeg8\$name.exe")
  )
  foreach ($p in $candidates) { if (Test-Path -LiteralPath $p) { return $p } }
  throw "找不到 $name，请先安装 ffmpeg 并加入 PATH"
}

$ffmpeg  = Resolve-Tool "ffmpeg"
$ffprobe = Resolve-Tool "ffprobe"

# 1. meta
$metaJson = & $ffprobe -v error -show_entries format=duration,size,bit_rate -show_entries stream=codec_type,codec_name,width,height,r_frame_rate,nb_frames -of json $Path
$meta = $metaJson | ConvertFrom-Json
$v = $meta.streams | Where-Object { $_.codec_type -eq "video" } | Select-Object -First 1
$dur = [double]$meta.format.duration
"片源: $Path"
"时长: {0:N2}s / 分辨率: {1}x{2} / 帧率: {3} / 视频帧数: {4}" -f $dur, $v.width, $v.height, $v.r_frame_rate, $v.nb_frames
"建议抽帧数（1fps 约等于镜头数上限）: {0}" -f [math]::Floor($dur)

# 2. 输出目录
if (-not $OutDir) {
  $parent = Split-Path -Parent $Path
  $OutDir = Join-Path $parent ("frames_{0}fps" -f $Fps)
}
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
Get-ChildItem -LiteralPath $OutDir -Filter "f_*.jpg" -ErrorAction SilentlyContinue | Remove-Item -Force

# 3. 抽帧
$vf = "fps=$Fps,scale=${Scale}:-1"
$ffArgs = @("-y")
if ($Start) { $ffArgs += @("-ss", $Start) }
if ($End)   { $ffArgs += @("-to", $End) }
$ffArgs += @("-i", $Path, "-vf", $vf, "-q:v", "3")
if ($MaxFrames -gt 0) { $ffArgs += @("-frames:v", "$MaxFrames") }
$ffArgs += @((Join-Path $OutDir "f_%03d.jpg"))

& $ffmpeg @ffArgs 2>&1 | Select-Object -Last 2 | Out-Null

$files = Get-ChildItem -LiteralPath $OutDir -Filter "f_*.jpg" | Sort-Object Name
"输出目录: $OutDir"
"抽帧: {0} 张（帧号 f_001 对应 0s，每张代表 {1}s 间隔）" -f $files.Count, (1 / $Fps)
if ($files.Count -eq 0) { throw "抽帧失败，检查片源是否可解码" }

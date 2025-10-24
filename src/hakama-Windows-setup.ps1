# ── 最低限の実用セット（UE5/Rider、ゲーム、配信、セキュリティ） ──
# 管理者の Windows Terminal / PowerShell で実行推奨

# 0) WinGet の基本: 公式ヘルプ  https://learn.microsoft.com/windows/package-manager/winget/
#    -e / --exact でID厳密一致、--silent を付けると静かに入る（インタラクティブが必要なものは外す）

# 1) JetBrains系（Toolbox→RiderはToolboxから入れる運用）
winget install -e --id JetBrains.Toolbox                        # JetBrains Toolbox（IDE一元管理）  【ID確認】:contentReference[oaicite:0]{index=0}

# 2) UE5本体ランチャー
winget install -e --id EpicGames.EpicGamesLauncher              # Epic Games Launcher（Unreal Engine） 【ID確認】:contentReference[oaicite:1]{index=1}

# 3) RiderでUE5 C++をビルドするための MSVC/SDK（VS本体は不要→Build ToolsでOK）
#    公式: コマンドライン引数でワークロード指定（VCTools + Win10/11 SDK） :contentReference[oaicite:2]{index=2}
winget install -e --id Microsoft.VisualStudio.2022.BuildTools --override "--quiet --wait --norestart --add Microsoft.VisualStudioWorkload.VCTools;includeRecommended --add Microsoft.VisualStudio.Component.Windows10SDK.22621"   # 例：SDK 22621

# 4) VC++ 再頒布（2015–2022 統合 x64）
winget install -e --id Microsoft.VCRedist.2015+.x64            # VC++ Redist 2015–2022 (x64)  【ID確認】:contentReference[oaicite:3]{index=3}

# 5) ゲーム系ランチャー（必要な方だけ）
winget install -e --id Valve.Steam                              # Steam  【ID確認】:contentReference[oaicite:4]{index=4}
winget install -e --id ElectronicArts.EADesktop                 # EA app（BF6 など）【ID確認】:contentReference[oaicite:5]{index=5}

# 6) 配信・実用ツール
winget install -e --id OBSProject.OBSStudio                     # OBS Studio（公式もwinget記載）【ID確認】:contentReference[oaicite:6]{index=6}
winget install -e --id Guru3D.Afterburner                       # MSI Afterburner  【ID確認】:contentReference[oaicite:7]{index=7}
winget install -e --id TechPowerUp.GPU-Z                        # GPU-Z            【ID確認】:contentReference[oaicite:8]{index=8}
winget install -e --id Andersama.obs-asio                     # （必要なら）OBS ASIO プラグイン  【ID確認】:contentReference[oaicite:9]{index=9}
winget install -e --id Wondershare.Filmora                     # WondershareFilmora 動画編集用

# 7) ボイス＆コミュニケーション
winget install -e --id Discord.Discord                          # Discord           【ID確認】:contentReference[oaicite:10]{index=10}
winget install -e --id Voicemod.Voicemod                        # Voicemod          【ID確認】:contentReference[oaicite:11]{index=11}

# 8) ブラウザ（最小：Firefox。Edgeは標準搭載／Chromeは任意）
# winget install -e --id Mozilla.Firefox                          # Firefox           【ID確認】:contentReference[oaicite:12]{index=12}
winget install -e --id Google.Chrome                           # （任意）Chrome  【ID確認】:contentReference[oaicite:13]{index=13}

# 9) 映像コーデック（AV1動画の互換性保険：Microsoft Store 経由）
winget install -e --id 9MVZQVXJBQ9V --source msstore            # AV1 Video Extension（公式 Store ID）【ID確認】:contentReference[oaicite:14]{index=14}

# 10) セキュリティ
winget install -e --id ESET.Security                            # ESET セキュリティ  【ID確認】:contentReference[oaicite:15]{index=15}

# 11) 便利系（必要ならだけ）
winget install -e --id 7zip.7zip                              # 7-Zip             【ID確認】:contentReference[oaicite:16]{index=16}
winget install -e --id Git.Git                                # Git for Windows   【ID確認】:contentReference[oaicite:17]{index=17}
winget install -e --id Anaconda.Anaconda3                     # Anaconda3 Pythonの学習用に

# 12) Note系 
winget install -e --id Obsidian.Obsidian                      
winget install -e --id Notion.NotionCalendar
winget install -e --id Notion.Notion

# ── 最後に（任意）：一括アップデートの型 ──
winget upgrade --all --include-unknown    # 公式の install/upgrade 基本  【参照】:contentReference[oaicite:18]{index=18}

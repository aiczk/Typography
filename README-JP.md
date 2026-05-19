# Typography

VRChat アバターに文字・画像・パーティクルを描画。`Typography` / `Imagery` / `Particler` の 3 シェーダーをマテリアルプロパティで制御するため、ランタイム C# は不要で、Animator からすべて動かせます。

[![Unity 2022.3+](https://img.shields.io/badge/Unity-2022.3+-black.svg)](https://unity.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

[English](README.md) | [Changelog](CHANGELOG.md)

## パフォーマンス

Fragment Shader 命令数の比較（Unity compiled shader stats, d3d11）：

|                | Math    | Texture | Branch |
|----------------|--------:|--------:|-------:|
| **Typography** | **920** | **3**   | **31** |
| SSVFX          | 3,702   | 102     | 201    |
| TexSvfx        | 5,585   | 210     | 255    |

平均フレームコスト：

|                | Avg          | 比率   |
|----------------|-------------:|------:|
| **Typography** | **0.471 ms** | **1x** |
| SSVFX          | 0.851 ms     | 1.8x  |
| TexSvfx        | 6.094 ms     | 13.0x |

数値はテキストシェーダー単独。Imagery と Particler は別 draw call で描画されます。

## インストール

Unity 2022.3 LTS 以降、Built-in Render Pipeline、[Thry Editor](https://github.com/Thryrallo/ThryEditor) が必要です。

1. Thry Editor をインポート
2. Typography unitypackage をインポート
3. `Prefab/` 配下に 3 種のサンプルマテリアルが追加されます：
   - `GekikaraStore_Typography.mat` (テキスト)
   - `GekikaraStore_Imagery.mat` (画像)
   - `GekikaraStore_Particler.mat` (パーティクル)

## クイックスタート

1. `Prefab/GekikaraStore_Typography.mat` を自分のプロジェクト配下にコピーしてリネーム
2. `MeshFilter` + `MeshRenderer` を持つ GameObject に assign
3. マテリアルインスペクタを開き、**Fonts** にフォント asset を追加
4. **Layer 0** を開き、**Use** を ON、**Text** に文字入力
5. **Gen** をクリック — アトラスと mesh が生成・assign される
6. エフェクト (Typewriter、Outline、Fractal Noise 等) を調整

Image と Particle も同じ手順で使えます。こちらは Gen 不要 (同梱の静的 mesh を使用)。

## エフェクト

各 layer (マテリアルあたり 32 layer) で利用可能：

- **Typewriter** — 文字を順次または slide window で表示。Direction (LTR / RTL / Center Out)、Group By (Character / Word / Line)。In / Out 各 phase に独立した progress と transform オフセット
- **Centering** — Typewriter のアニメ中も表示中の文字列を常に layer 中央に配置
- **Spacing** — 文字間隔。Center / Left / Right アンカー
- **Scatter** — random または directional な per-char 移動
- **Repeater** — レイヤーを 1～16 個複製、per-copy の transform オフセット
- **Curve Path** — per-char の X/Y/Z 位置を AnimationCurve で駆動
- **Path Shape** — Circle / Rectangle のパスに沿って文字列を曲げる
- **Shake** — random per-frame jitter
- **Outline** — Outline (塗り) または Stroke (縁取り) モード、角の丸み調整可
- **Fractal Noise** — 6 種類の noise (Simplex / Flow / FBM / Turbulence / Ridged / Marble) で色変調

## 制限事項

- 1 layer あたり 255 文字まで（超える場合は複数 layer に分割）
- Gen を押す前にマテリアルを asset として保存しておくこと
- フォントの追加・削除は再 Gen が必要
- Repeater count は baked max まで Animator で操作可能 — runtime で使う最大値以上の値を bake-time max に設定
- Built-in RP のみ対応（URP / HDRP 非対応）
- PC および PC VR (Index / Vive / Quest-Link 等)。Quest standalone は対象外

## ライセンス

MIT. [LICENSE](LICENSE) 参照。

依存関係：
- [Thry Editor](https://github.com/Thryrallo/ThryEditor)
- [msdf-atlas-gen](https://github.com/Chlumsky/msdf-atlas-gen) (vendored)

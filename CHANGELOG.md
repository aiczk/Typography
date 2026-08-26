# Changelog

## [3.2.0] - 2026-08-26

TypographyとImageryの表現を拡張し、生成処理と描画の安定性を改善したアップデートです。TypographyにSkew、ImageryにShatterを追加し、Transformによって画面内の文字が消える問題や、Typewriter・Path Shapeを組み合わせたときの位置ずれを修正しました。

### Breaking Changes

- **Typography meshの再生成**: 文字meshの形式を変更しました。既存のTypography materialをv3.2.0のshaderへ切り替えた後、materialごとにGenを実行してください。旧meshのままでは文字が正しく表示されません
- **Imagery / Particler meshの差し替え**: MeshFilterに、v3.2.0同梱の `Imagery_Mesh.asset` / `Particler_Mesh.asset` をそれぞれ割り当て直してください。旧meshは自動的には置き換わりません

### Added

- **Typography Skew**: 各text layerにSkewを追加しました。文字を左右へ傾けられ、複数行やPath Shapeと組み合わせた場合もそれぞれの表示位置を基準に変形します
- **Imagery Shatter**: 各Image layerに、画像を破片へ分割して飛散させるShatterを追加しました。Progress / Shard Count / Stagger / Fade / Origin / Distance / Rotation / Gravity / Seedで動きを調整できます
- **ドキュメントサイト**: セットアップ、各機能、更新手順、トラブルシューティングを [typography.aiczk.com](https://typography.aiczk.com/) に公開しました

### Changed

- **Gen処理の安全性を改善**: Gen中にtext・font・Repeater Countが変更された場合は古い生成結果を破棄するようにしました。生成や保存に失敗した場合は以前のatlas・mesh・material設定を復元し、Typography専用ではないRendererのmeshは置き換えません
- **Particler meshを軽量化**: 頂点に保存していた粒子情報をshader側で生成するようにし、同梱meshのデータ量を削減しました。この変更により、同じmaterial設定とRandom Seedでも粒子の配置パターンはv3.1.0と異なります
- **ImageryのLock最適化**: Animatorから操作されず無効になっているImage layerを、Lock時にshaderから除去できるようにしました
- **Imageryの画像サンプリングを統一**: すべてのImage layerをBilinear + Repeatでサンプリングするようにしました。Image 0のTexture Import Settingsが他のlayerの見え方へ影響しなくなります
- 同梱のmsdf-atlas-genをv1.4.0へ更新しました

### Fixed

- RendererのTransformやRoot Transformの組み合わせによって、画面内にあるWorld空間の文字が消える問題を修正しました。Typography側の粗いフラスタムカリングを廃止しています（報告・原因調査: [@anatawa12](https://github.com/anatawa12), [#2](https://github.com/aiczk/Typography/issues/2), [#3](https://github.com/aiczk/Typography/pull/3)）
- Typewriter / Scatterで回転とScaleを組み合わせたときに文字がlayer原点へ寄る問題と、Path Shape上でWord / Line単位のエフェクトの基準位置がずれる問題
- TypewriterのWindowモードでDirectionがRight to Left / Center Outのとき、表示中の範囲が正しく中央へ配置されない問題
- text末尾の改行が余分な空行として扱われ、Group By = LineやPath Shapeの配置へ影響する問題
- UTF-16サロゲートペアで表される文字が、Gen時にatlasへ正しく含まれない問題
- Fractal Noiseを適用した半透明の文字端が明るくなりすぎる問題
- Curveの中心に保存値との不整合による微小なずれが発生する問題。中心をcurve dataから直接求めるようにしました
- 旧バージョンを残したままインポートした場合や、他のassetと併用した場合に、カスタムインスペクタのdrawer名が競合する問題
- すべてのImage layerを無効にしたImagery materialをLockすると、shaderのコンパイルエラーが発生する問題

---

## [3.1.0] - 2026-06-24

VRでの見え方を全面的に修正し、あわせてParticleシステムを刷新したアップデートです。Screen空間のテキスト・画像・パーティクルがVRでも自然に融像する正しい立体視になり、ParticleはAnimationモードを選ぶ新しい設定体系になりました。

### Breaking Changes

- **VR FOVの削除**: `_VRFOV` プロパティを削除しました。FOVはCamera SettingsのFOV（`_CameraFOV`）に一本化され、デスクトップとVRで同じ構図・同じズーム挙動になります。FOVをAnimatorで動かすズーム演出も両環境で同一に効きます。旧バージョンでVR FOVをAnimator駆動していた場合、そのカーブは無効（no-op）になるため再調整してください
- **Particleシステムの刷新**: Particleの設定体系を全面的に作り直しました。プロパティ構成が一新されたため、旧バージョンのParticleマテリアルの設定は引き継げません。再設定が必要です

### Added

- **VR Screen Distance**: Camera Settingsに追加しました。VRでScreen空間コンテンツが表示される仮想スクリーンまでの距離（メートル、デフォルト1.2）を調整できます。アバターのスケールに合わせて自動補正されるため、巨大化・小型化しても見かけのサイズ・距離は一定です
- **Typewriter Hide Count**: Windowモードに追加しました。先頭から指定数のユニット（文字/単語/行）を隠します。Visible / Animating Countと組み合わせると、歌詞のような「単語を1つずつ順に表示」がAnimatorのキーフレームだけで作れます
- **表示ユニットの厳密センタリング**: Window幅が1（Visible + Animating = 1）かつCentering Onのとき、表示中の単語/行/文字が正確に中央へ配置されるようになりました
- **Particle Animationモード**: 11種のプリセット運動（Explosive / Cone / Vortex / Fire / Jet / Fractalなど）から選んでパーティクルの動きを決められるようになりました。速度・重力・抵抗などのパラメータと組み合わせて調整できます。設定体系はAfter EffectsのCC Particle Worldを踏襲しているため、AE経験者はそのままの感覚で扱えます
- **Particleのover-life表現**: 寿命に沿った色変化（Life Rampグラデーション）、サイズカーブ、進行方向への伸び（Motion Stretch）、距離による減衰（Depth Cue）、Fade Distanceを追加しました。ブレンドモード・ZWrite・Cull・ZTestもマテリアルから選べます

### Changed

- **VRの投影方式を刷新**: Screen空間モードは、VRでは「頭の正面・指定距離に浮かぶ16:9の仮想スクリーン」として表示されるようになりました。実際の片目ごとの投影行列を通すため、HMDの機種（Index / Vive / Quest Link等）を問わず正しい立体視になります
- **ImageのZWrite既定をOffに変更**: ImageシェーダのZWriteデフォルトをOffにしました。新規マテリアルは深度を書き込まずに描画されます（半透明画像で一般的な挙動）。既存マテリアルの保存値は変わりません

### Fixed

- VRで目のピントを意識的に合わせないと文字が二重に見える問題（旧方式は左右の目に発散方向の視差誤差を生んでいました）
- VRで横方向に引き延ばされて・はみ出して見える問題
- Typewriter Centeringの不具合4件: Outアニメ中にテキストが中央から逆方向へずれていく問題、Windowモード + Outで大きく横へジャンプする問題、WindowモードでGroup ByがWord / Lineのときセンタリング量の計算単位が誤っていた問題、WindowモードでDirectionが一部無視される問題
- Curveレイヤが意図せず変位する問題（デフォルト状態＝無効果のはずのCurveレイヤに、保存値との不整合で微小なオフセットが出ていました）
- 円形パスを楕円にしたとき、グリフの向きが位置と合っていなかった問題
- 行頭がスペースで始まる行で、Group By = Wordのエフェクトの単語の数え方が1つずれていた問題
- 不正な単独サロゲート（ペアにならないUTF-16サロゲート）を含むテキストでベイク結果が壊れる問題（該当文字をスキップするようにしました）

---

## [3.0.0] - 2026-05-19

Text / Image / Particleが独立したshaderとして動作する大型アップデートです。font管理・Typewriter・Stencil・デフォルト値など多くの面で挙動が変わっています。v2からのアップグレードではmaterialとアトラスの再生成が必要です。

### Breaking Changes

- **Shaderの分割**: 旧モノリスシェーダを廃止し、用途別に3つに分離しました。Textは `GekikaraStore/Typography`、Imageは `GekikaraStore/Imagery`、Particleは `GekikaraStore/Particler` を使用してください
- **Meshアセット**: Text meshはマテリアルごとに `Typography_Mesh.asset` が自動生成されるようになりました。Image / Particle meshはパッケージ同梱の共有asset (`Imagery_Mesh.asset` / `Particler_Mesh.asset`) を使います
- **FX Passの廃止**: グローバル後段合成パスは無くなりました。`_FXPassUse` / `_FXGrabTexture` プロパティはありません。代わりに各layerのBlend Modeを使ってください
- **DataTextureの廃止**: 文字列をテクスチャに焼く方式をやめ、meshのvertex属性に直接ベイクするようになりました。旧DataTexture assetは不要です
- **Font参照の作り直し**: 各layerのfont選択を「Fontsリストの何番目か」ではなく「どのフォントassetか」で記録するようになりました。これによりFontsリストからfontを削除しても、他のlayerが黙って別のfontに切り替わらなくなります。既存materialはインスペクタで開いた時点で自動的に新形式へ移行します
- **未保存materialのGen不可**: マテリアルをassetとして保存していないとGenボタンが「先に保存してください」エラーになります。アトラスの出力先を安定させるためです
- **1 layer 255文字制限**: 1つのtext layerに256文字以上入れるとGenが止まります。複数layerに分けてください
- **カーニングの廃止**: カーニング合成は無くなりました
- **デフォルト位置の変更**: Camera Position `(0, 0, -50)`、各Layer Position `(0, 0, 0)` になりました。初期状態でテキストがカメラ前に表示されます

### Added

- **Typewriter Centering**: 文字が1つずつ表示されている途中も、テキスト全体が常に中央に配置されるモードを追加しました。Typewriterセクション内のCenteringをOnにすると有効になります。Centering Smoothで「1文字ずつカクッと動く」か「滑らかに動く」かを調整できます
- **Color Mask**: Rendering SettingsにColor Maskプロパティを追加しました。Offにすると色は描かずにStencilだけ書き込むので、別materialと組み合わせて「単色の中に文字形の穴」のようなくり抜き表現が作れます
- **Gen中のUIロック**: Genを実行している間、そのマテリアルのtext入力 / font選択 / Fontsリストは自動的にロックされます。生成中に編集して結果が壊れる事故を防ぎます
- **Particle数の即時調整**: Particle shader側で粒子数の上限を超えた分をruntime cullします。Gen不要で粒子数を増減できるようになりました

### Fixed

- Fontsリストからfontを削除した時に、別のlayerの文字が黙って別fontに切り替わるバグ
- Windows改行コード (`\r\n`) を含むテキストで行幅計算が崩れるケース
- 複数フォント間で同じUnicodeを持つglyphが上書きされる問題
- インスペクタ周りの初期値・表示バグ複数 (ImageのFlipbook Speedが他レイヤーに干渉する、全レイヤーのヘッダーが "Image 0" になる、プロパティ変更のたびにPosition Zが勝手に増えるなど)
- `clip()` 順序の問題でblock fadeがAlpha Cutoffの挙動と干渉するケース
- SpacingとAnchorとCenteringが組み合わさった時の位置ズレ

### Removed

- 旧モノリスシェーダ `GekikaraStore/Typography` (3 shader分割により役目を終了)
- FX Pass関連プロパティ・処理一式
- DataTexture関連処理一式 (meshベイクへの移行に伴い不要)
- カーニング関連処理 (出力アトラスから完全に削除)

---

## [2.4.0] - 2026-02-02

VR対応の改善と不具合修正です。

### Changed

- VR Scale → VR FOVに変更
  - カメラ位置に依存しない、より直感的なVR調整方式に変更しました
  - Camera Settings内にVR FOVプロパティを追加（デフォルト: 110）
  - VR環境では自動的にVR FOVが使用されます

### Fixed

- 10番目以降のテキストレイヤーが表示されない不具合を修正

---

## [2.3.0] - 2026-02-01

シェーダーの構造を見直しました。新エフェクト追加と一部機能の削除を含みます。
また、シェーダーパスをGekikaraStore/v2.3.0/Typographyに変更しました。

### Added

- Fractal Noise
	- 文字にフラクタルノイズをかけられるようになりました(Simplex, Curl, FBM, Turbulence, Ridged, Murble)

### Changed

- Typewriter
	- Fade Widthフィールドを追加しました。今まで文字が完全に出現するまで次の文字は表示されませんでしたが、このパラメータを操作するとそれを調整できます。
	- 要はなめらかに表示できるということです。
	
- Shadow & Glow
	- 手法を見直し、軽量に美しいシャドウが表示できるようになりました。

### Removed

- Lock In Optimized Shader
	- バグがあったので削除しました。

- MatCap, Texture
	- Fractal Noiseの方が軽量かつ様々な表現が出来るので削除しました。

---

## [2.1.0] - 2026-01-07

マイナーアップデート。新エフェクト追加と一部機能の削除を含みます。
テクスチャの再利用をおこなうため、自動的にTextureArrayにする機能をつけています(実験的)

### Added

- Typewriter
  - Centering有効時のスムーズ値を調整できるようになりました

- Outline
  - アウトラインの角を丸くできるようになりました
  - アウトラインをもっと太くできるようにしました

- MatCap
  - テキストにMatCapを適用できるようになりました
  - Bevel/Blendで効果を調整可能です

- Texture
  - テキストにテクスチャを適用できるようになりました
  - Glyph UV / World UVモードを選択可能です

- Particle
  - パーティクルを出せるようになりました
  - スクリーンスペース・ワールドスペース両方で使えます
  - 空間演出におすすめです

- Image
  - 32個の画像を出せるようにしました
  - Flipbook, Chromakeyに対応しています

### Changed

- Lock In Optimized Shader
  - シェーダーはビルド時に最適化されるようになりました
  - 検証はしましたが、もしバグってたらごめんなさい

- UI Changed
  - 各項目に色を付けてわかりやすくしました
  - Root TransformをText Settingsの外に置くように修正しました

- Shadow Dither
  - ディザパターンの名前を変更しました
  - Hash → Uniform, IGN → Golden, R2 → Halton

### Removed

- Gradient
  - グラデーション機能を削除しました
  - テクスチャの方を使用してください

- Debugger Animation
  - メンテが大変になってきたので一旦削除しました
  - 次のアプデで動くようにしたいですが、優先度とモチベは低いです

- Imagery
  - マテリアル間でのCamera Settingsの同期ができなかったので削除しました

---

## [2.0.0] - 2025-12-22

パフォーマンス改善・リファクタリング・機能追加がメインのアップデートです。
破壊的変更が含まれています。

### Fixed

- Typographyの設定ファイルのパスを`_Typography`から`Typography_Atlases`に修正しました
- Project名をタイプするたびにフォルダが生成されるのを修正しました
- Drop ShadowのSoftnessが全然ソフトじゃないのを修正しました
- DataTexture / FontArray保存時に発生していたアセット名警告を修正しました

### Added

- Imagery
  - Imageryシェーダーを追加しました
  - 画像のみを表示するシンプルなシェーダーです
  - エフェクトは今後増やすつもりです(優先度低)

- Debugger
    - ScreenSpaceテキスト専用のエディタウィンドウを追加しました
    - Typography > Debuggerからアクセス可能です
    - AnimationWindow連携もしていますが、不安定な箇所もあるのでアルファ版です
    - Imageryにはまだ対応していません

- Spacing Anchor
    - Spacingの基準点を選択できるようになりました
    - Center：中央を基準に左右へ拡大縮小（デフォルト）
    - Left：左端を固定し、右へ拡大
    - Right：右端を固定し、左へ拡大
    - Spacingが0のときは全モードで同一の表示になります

- Typewriter Centering
  - テキストの中央揃えができるようになりました
  - アニメーション中もレイアウトが崩れません

- Typewriter Smooth
  - 文字が表示される際のフェード幅を調整できるようになりました
  - 0でハードエッジ、1で滑らかなトランジションになります

- Typewriter Scale
  - 文字出現時にスケールアニメーションを適用できるようになりました
  - ポップインのような演出が可能です

- Outline Stroke Mode
    - OutlineにStrokeモードを追加しました
    - 従来のOutline（塗りあり）に加え、輪郭線のみの描画が可能になりました

- Gradient
    - テキストにグラデーションを適用できるようになりました
    - 水平方向と垂直方向の切り替えが可能です
    - Color A / Color Bで開始色と終了色を指定できます
    - Intensityスライダーでグラデーションの強度を調整できます

- Shadow Dither
    - ソフトシャドウのディザパターンを選択できるようになりました
    - Hash：ランダムなノイズパターン
    - IGN：Interleaved Gradient Noise（TAA向け）
    - R2：低差異列による均一な分布

- Shadow Samples
    - ソフトシャドウのサンプル数を4〜32の範囲で調整できます
    - 品質とパフォーマンスのバランスを取れるようになりました

- Stencil Settings
  - ステンシルバッファを完全に制御できるようになりました
  - マスク処理やポータルエフェクトに対応します

- Quad Padding
  - 文字ごとのQuadサイズを変更できるパラメータを追加しました
  - 文字やエフェクトが見切れることがなくなりました

- VR Scale
  - VR環境下での見え方を調整できるようになりました
  - VR Scaleで調整可能です

### Changed

- Space
  - `World Space` のトグル形式を廃止し、`Space` 列挙型（Screen / World）に変更しました
  - UIの一貫性が向上しています

- Camera Settings
  - カメラのPositionを中心としてRotationが適用されるようになりました
  - より直感的なカメラ操作が可能になっています
  - v1系とは互換性がありません

- Text Settings
  - 座標系を標準座標系（Z-が前方）に統一しました
  - v1系とは互換性がありません

- Curve Move
  - カーブの中心点を補正するパラメータを追加しました
  - Intensityを増減させてもテキストが意図しない位置にズレないようになりました

- Curve Rotation
  - 曲線に沿った文字の回転を改善しました
  - カーブの接線方向に沿って自然に回転するようになりました

- Shader Architecture
  - シェーダーコードをCore.hlsl / Effects.hlsl / Macros.hlslに分割しました
  - 保守性と可読性が向上しています

- v2f Structure
  - 頂点シェーダーからフラグメントシェーダーへのデータ転送を最適化しました

- MSDF Rendering
  - レンダリングで使用する値を事前計算するようにしました
  - シェーダーの動作がさらに軽量になりました

### Removed

- Image Mode
  - Imageモードを削除しました
  - テキスト描画に機能を集中させ、シェーダーを軽量化しています

- Debug Mode
  - Debugモードを削除しました
  - デバッグ機能はTypographyDebugger.csに置き換えられました

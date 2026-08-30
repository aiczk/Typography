# Typography

A shader suite for rendering and animating text, images, and particles on VRChat avatars. Its material properties can be driven by Animator, with no runtime C# scripts.

[![Unity 2022.3+](https://img.shields.io/badge/Unity-2022.3+-black.svg)](https://unity.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

[Documentation](https://typography.aiczk.com/) | [Releases](https://github.com/aiczk/Typography/releases) | [Changelog](CHANGELOG.md)

## Included shaders

| Shader | Purpose |
| --- | --- |
| **Typography** | Renders and animates up to 32 layers of text using generated font atlases and meshes. |
| **Imagery** | Renders and animates up to 32 image layers. |
| **Particler** | Renders GPU particles with controls modeled after After Effects CC Particle World. |

## Requirements

- Unity 2022.3 LTS or later
- Built-in Render Pipeline (URP and HDRP are not supported)
- [Thry Editor](https://github.com/Thryrallo/ThryEditor)
- PC and PC VR; Quest standalone is not supported

Generating Typography font atlases and meshes requires the Unity Editor on Windows. Generated materials can be displayed without running the generator.

## Installation

1. Install [Thry Editor](https://github.com/Thryrallo/ThryEditor).
2. Download the latest unitypackage from [Releases](https://github.com/aiczk/Typography/releases) and import it into your Unity project.
3. Add the prefab you want to use to your scene:
   - `Prefab/p_Typography.prefab`
   - `Prefab/p_Imagery.prefab`
   - `Prefab/p_Particler.prefab`

## Getting started

- **Typography:** The prefab includes a pre-generated sample. To change its text, add your own font to **Fonts**, select it in a text layer, and click **Gen**.
- **Imagery:** Select an image and enable the layer.
- **Particler:** Enable and adjust its Emission, Producer, Physics, and Particle groups.

See the [documentation](https://typography.aiczk.com/) for setup, animation, effects, updates, and troubleshooting.

## License

Typography's original code is licensed under the [MIT License](LICENSE). Notices for bundled third-party components are provided in [THIRD-PARTY-LICENSES.md](THIRD-PARTY-LICENSES.md).

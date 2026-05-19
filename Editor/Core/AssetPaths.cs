using System.IO;
using UnityEditor;
using UnityEngine;

namespace Typography.Editor.Core
{
    public static class AssetPaths
    {
        private const string AtlasRootFolder = "Assets/Typography_Atlases";

        // Returns null for unsaved materials. Gen requires an asset GUID to derive a stable folder;
        // unsaved mats would all share a single fallback folder and overwrite each other's atlases.
        public static string GetAtlasPathForMaterial(Material mat)
        {
            if (mat == null) return null;
            var matPath = AssetDatabase.GetAssetPath(mat);
            if (string.IsNullOrEmpty(matPath)) return null;
            var matGuid = AssetDatabase.AssetPathToGUID(matPath);
            return $"{AtlasRootFolder}/{matGuid}/atlas.asset";
        }

        // Stable in-memory key for editor caches. Falls back to InstanceID for unsaved mats so
        // drawers can still render while Gen remains gated on a saved asset path.
        public static string GetMaterialKey(Material mat)
        {
            if (mat == null) return null;
            var matPath = AssetDatabase.GetAssetPath(mat);
            return string.IsNullOrEmpty(matPath)
                ? $"InMem:{mat.GetInstanceID()}"
                : AssetDatabase.AssetPathToGUID(matPath);
        }

        public static string GetAtlasFolder(string atlasPath) => Path.GetDirectoryName(atlasPath).Replace('\\', '/');

        public static string GetTextMeshPath(string atlasPath) => $"{GetAtlasFolder(atlasPath)}/mesh.asset";

        public static string ToFullPath(string assetPath) => Path.GetFullPath(Path.Combine(Application.dataPath, "..", assetPath));

        public static void EnsureDirectoryExists(string assetPath)
        {
            var dir = Path.GetDirectoryName(assetPath).Replace("\\", "/");
            var fullPath = ToFullPath(dir);
            if (!Directory.Exists(fullPath))
                Directory.CreateDirectory(fullPath);
        }
    }
}

#!/usr/bin/env python3

import json
import sys
from pathlib import Path

if len(sys.argv) != 2 or (sys.argv[1] != "before" and sys.argv[1] != "after"):
    raise SystemExit("before or after?")

THIS = Path(__file__).resolve()
WORKING_FOLDER = THIS.parent


class PatchBundle:
    Morphe = "morphe.json"
    Piko = "piko.json"
    DeVanced = "devanced.json"


class Package:
    YouTube = "com.google.android.youtube"
    YouTubeMusic = "com.google.android.apps.youtube.music"
    Reddit = "com.reddit.frontpage"
    Twitter = "com.twitter.android"
    Instagram = "com.instagram.android"
    Facebook = "com.facebook.katana"


is_universal_patch = lambda patch: type(patch["compatiblePackages"]) is not list
is_experimental_target = lambda target: target["isExperimental"] == True


def get_app_version_and_patches_for(
    patch_bundle_json_filename: PatchBundle, package_name: Package
):
    patch_bundle_json_path = Path(WORKING_FOLDER, patch_bundle_json_filename)
    if not patch_bundle_json_path.is_file():
        raise SystemExit(
            f"Where's the patch bundle JSON file?\n{patch_bundle_json_path}"
        )
    patch_bundle = json.loads(patch_bundle_json_path.read_text())
    patches = patch_bundle["patches"]

    non_universal_patches = [
        patch for patch in patches if not is_universal_patch(patch)
    ]

    available_targets = sorted(
        {
            (package["packageName"], target["version"])
            for patch in non_universal_patches
            for package in patch["compatiblePackages"]
            for target in package["targets"]
            if not is_experimental_target(target)
        },
        reverse=True,
    )

    def highest_version_of(package_name):
        matching_targets = [
            version for name, version in available_targets if name == package_name
        ]
        return matching_targets[0] if len(matching_targets) > 0 else None

    def patches_and_description_for(package_name):
        return sorted(
            f'"{patch["name"]}" # {patch["description"]}'
            for patch in non_universal_patches
            if package_name
            in [package["packageName"] for package in patch["compatiblePackages"]]
        )

    output_file = Path(WORKING_FOLDER, f"{sys.argv[1]}-{package_name}.txt")
    output_file.write_text(
        "\n".join(
            [
                highest_version_of(package_name),
                "\n".join(patches_and_description_for(package_name)),
            ]
        )
    )
    print(package_name)


get_app_version_and_patches_for(PatchBundle.Morphe, Package.YouTube)
get_app_version_and_patches_for(PatchBundle.Morphe, Package.YouTubeMusic)
get_app_version_and_patches_for(PatchBundle.Morphe, Package.Reddit)
get_app_version_and_patches_for(PatchBundle.Piko, Package.Twitter)
get_app_version_and_patches_for(PatchBundle.DeVanced, Package.Facebook)

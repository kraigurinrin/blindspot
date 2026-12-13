use std::env;
use std::fs;
use std::path::{Path, PathBuf};

fn copy_dir_recursive(src: &Path, dst: &Path) {
    fs::create_dir_all(dst).expect("failed to create assets target dir");
    for entry in fs::read_dir(src).expect("failed to read canonical assets dir") {
        let entry = entry.expect("dir entry");
        let ty = entry.file_type().expect("file type");
        let target = dst.join(entry.file_name());
        if ty.is_dir() {
            copy_dir_recursive(&entry.path(), &target);
        } else {
            fs::copy(entry.path(), &target).expect("failed to copy 3D asset");
        }
    }
}

fn main() {
    slint_build::compile("ui/home.slint").expect("Slint UI compilation failed");

    let manifest_dir = PathBuf::from(env::var("CARGO_MANIFEST_DIR").unwrap());
    let canonical_assets = manifest_dir.join("../../assets/instruments");
    println!("cargo:rerun-if-changed={}", canonical_assets.display());

    if canonical_assets.is_dir() {
        if let Ok(out_dir) = env::var("OUT_DIR") {
            // OUT_DIR is target/<profile>/build/<pkg>/<hash>/out -> go up 4 levels to target/<profile>
            let out_path = PathBuf::from(out_dir);
            if let Some(profile_dir) = out_path.ancestors().nth(4) {
                let dest = profile_dir.join("assets/instruments");
                copy_dir_recursive(&canonical_assets, &dest);
            }
        }
    }
}

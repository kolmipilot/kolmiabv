// Stops a release without the vehicle model.
//
// The model is not in the repository because of its size. HEMTT only warns about a missing model, and an empty
// placeholder or a Git LFS pointer in its place would go into the package unnoticed.

let model = HEMTT_RFS.join("addons").join("vehicle").join("data").join("kolmiabv_abv.p3d");
let hint = "Put the real model there before a release. It is only kept locally and in the release packages.";

if !model.exists() {
    fatal("The vehicle model addons/vehicle/data/kolmiabv_abv.p3d is missing. " + hint);
}

// Placeholders and pointers are text. The real model is binary, so reading it as text fails
let is_text = true;
try {
    model.open_file().read();
} catch {
    is_text = false;
}
if is_text {
    fatal("addons/vehicle/data/kolmiabv_abv.p3d is a placeholder and not the vehicle model. " + hint);
}

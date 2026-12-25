let tests = require("tests");
let flipper = require("flipper");

tests.assert_eq(1337, 1337);
tests.assert_eq("hello", "hello");

tests.assert_eq("compatible", sdkCompatibilityStatus(1, 0));
tests.assert_eq("firmwareTooOld", sdkCompatibilityStatus(100500, 0));
tests.assert_eq("firmwareTooNew", sdkCompatibilityStatus(-100500, 0));
tests.assert_eq(true, doesSdkSupport(["baseline"]));
tests.assert_eq(false, doesSdkSupport(["abobus", "other-nonexistent-feature"]));

tests.assert_eq("momentum", flipper.firmwareVendor);
tests.assert_eq(1, flipper.jsSdkVersion[0]);
tests.assert_eq(0, flipper.jsSdkVersion[1]);

// memory may be cleaned up while the arguments of a call are worked out
let text_start = "some text ";
let wrong_slices = 0;
for (let i = 0; i < 100; i++) {
    let text = text_start + i.toString() + ".";
    let part = text.slice(1, (text_start + "...").length);
    if (part !== "ome text " + i.toString() + ".") wrong_slices++;
}
tests.assert_eq(0, wrong_slices);

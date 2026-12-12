import { Config } from "@remotion/cli/config";
import fs from "fs";
// Use the preinstalled headless Chromium instead of downloading one.
const localChrome = process.env.REMOTION_BROWSER_EXECUTABLE || "/opt/pw-browsers/chromium_headless_shell";
if (fs.existsSync(localChrome)) {
  Config.setBrowserExecutable(localChrome);
}

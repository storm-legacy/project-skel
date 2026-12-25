# Dependencies

Applies to every tool, library, container image and action the project pins.

- Write simple logic yourself instead of adding a dependency.
- Pin the newest stable release that passes every check:
  - released at least 14 days ago
  - from an actively maintained project: a release or commit in the last 12 months
  - no known vulnerabilities
  - downloaded from the official source, with checksum or signature verification where the tool supports it
- If the newest release fails a check, pin the newest older stable release that passes.
- Never pin pre-releases, release candidates, nightly builds, `latest`, branches or version ranges.
- Instead of adding a dependency, you may copy the code you need from it only when its license is compatible with the repository's MIT license, such as MIT, BSD, ISC or Apache-2.0. Keep the original copyright and license notice with the copied code.
- Never copy code under GPL, LGPL, AGPL, MPL, SSPL or BUSL, or code without a license.

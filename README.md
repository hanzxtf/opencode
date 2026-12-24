# opencode

Config, skills, plugins, and hooks for Claude Code, Crush, and opencode.

---

## Attribution

`hooks/ponytail-statusline.sh` is from [@dietrichgebert/ponytail](https://github.com/DietrichGebert/ponytail) v4.10.0 by Dietrich Gebert, licensed under the [MIT License](https://opensource.org/licenses/MIT).

The `skills/creative-director` skill is from [smixs/creative-director-skill](https://github.com/smixs/creative-director-skill) by Serge Shima, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). See `skills/creative-director/LICENSE` and `skills/creative-director/NOTICE`.

The `skills/image-visual-skills` and `skills/video-visual-skills` skills are from [smixs/visual-skills](https://github.com/smixs/visual-skills) by Serge Shima, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). See `skills/image-visual-skills/LICENSE` and `skills/image-visual-skills/NOTICE`.

The `skills/viral-*` skills (`viral-hooks`, `viral-short-form`, `viral-short-form-ideas`, `viral-instagram-reels`, `viral-tiktok-content`, `viral-youtube-shorts`, `viral-captions-and-ctas`) are from [vyralcontent/content-skills](https://github.com/vyralcontent/content-skills), licensed under the [MIT License](https://opensource.org/licenses/MIT). See each skill's `LICENSE`.

The `skills/ig-*` skills (`ig-hook-extractor`, `ig-caption-writer`, `ig-carousel-planner`, `ig-content-planner`, `ig-hashtag-strategist`, `ig-audience-insights`, `ig-repurposer`, `ig-profile-optimizer`, `ig-humanizer`) are from [sergebulaev/instagram-skills](https://github.com/sergebulaev/instagram-skills), licensed under the [MIT License](https://opensource.org/licenses/MIT). See each skill's `LICENSE`. Not vendored: the repo root router (`name: instagram-marketing`) — it links to `skills/<name>` paths that do not resolve in this flat layout — and the `.codex-marketplace/` duplicate tree.

The `skills/paradedb-skill` skill is from [paradedb/agent-skills](https://github.com/paradedb/agent-skills), licensed under the [MIT License](https://opensource.org/licenses/MIT). See `skills/paradedb-skill/LICENSE`. Vendored: `SKILL.md`, `EXAMPLES.md`, `scripts/paradedb-docs` (fetches pages from the live docs site). Not vendored: the repo README, whose install instructions assume the repo layout.

The `skills/pydantic`, `skills/building-pydantic-ai-agents`, `skills/pydantic-ai-harness`, `skills/logfire-instrumentation`, `skills/logfire-query` and `skills/logfire-evals` skills are from [pydantic/skills](https://github.com/pydantic/skills) (commit `06d0f39`), licensed under the [MIT License](https://opensource.org/licenses/MIT). See each skill's `LICENSE`. Not vendored: the other `logfire-*` skills, the `migrating-*` skills, and the `plugins/` tree. `logfire-query` works best with the Logfire MCP server, which is not configured here.

The `skills/ffmpeg` skill is from [n0an/ffmpeg-skill](https://github.com/n0an/ffmpeg-skill), licensed under the [MIT License](https://opensource.org/licenses/MIT). See `skills/ffmpeg/LICENSE`.

The `skills/auto-subtitles` skill is from [sketch-man/claude-skill-auto-subtitles](https://github.com/sketch-man/claude-skill-auto-subtitles), licensed under the [MIT License](https://opensource.org/licenses/MIT). See `skills/auto-subtitles/LICENSE`.

The `skills/video-script` skill is from [xnomad-dev/claude-skills](https://github.com/xnomad-dev/claude-skills) (only `video-script-writer` was vendored, not the rest of that collection). The upstream repo ships **no license file**, so no explicit rights are granted. See `skills/video-script/NOTICE`.

The ten `skills/hyperframes*` and `skills/media-use` skills (`hyperframes`, `hyperframes-core`, `hyperframes-cli`, `hyperframes-animation`, `hyperframes-keyframes`, `hyperframes-creative`, `hyperframes-audio`, `hyperframes-registry`, `hyperframes-studio`, `media-use`) are the HyperFrames core skill set from [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes), licensed under [Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). See each skill's `LICENSE`.

Not vendored from that repo: the 11 on-demand workflow skills (`product-launch-video`, `faceless-explainer`, `general-video`, `motion-graphics`, `music-to-video`, `slideshow`, `embedded-captions`, `talking-head-recut`, `pr-to-video`, `figma`, `remotion-to-hyperframes`), the `registry/blocks/` examples, and the six repo-internal skills under `.claude/skills` / `.agents/skills`. Install those per project with `npx hyperframes skills update` or the `hyperframes-registry` skill.

The `skills/shopify` skill is from [Shopify/Shopify-AI-Toolkit](https://github.com/Shopify/Shopify-AI-Toolkit) (commit `edc77e4`, v1.21.6), licensed under the [MIT License](https://opensource.org/licenses/MIT). See `skills/shopify/LICENSE`. Not vendored: `skills/ucp`, the plugin manifests, and repo hooks/telemetry.

The `skills/brandkit`, `skills/image-to-code`, `skills/imagegen-frontend-mobile` and `skills/imagegen-frontend-web` skills are from [Leonxlnx/imagegen-skills](https://github.com/Leonxlnx/imagegen-skills) (commit `beb16b0`), licensed under the [MIT License](https://opensource.org/licenses/MIT). See the `LICENSE` in each skill directory.

The `skills/scientific-agent-skills` skill routes to 171 skills in `vendor/scientific-agent-skills`, from [K-Dense-AI/scientific-agent-skills](https://github.com/K-Dense-AI/scientific-agent-skills) (commit `e4e38c1`), licensed under the [MIT License](https://opensource.org/licenses/MIT) unless a skill's own `SKILL.md` declares another license. See `vendor/scientific-agent-skills/LICENSE.md`. Not vendored: `rowan`, `deepspot-m`, `what-if-oracle`, `glycoengineering`, `phylogenetics` and `primekg` (proprietary, noncommercial or unknown license), and the upstream docs and tests.

The `skills/huashu-design` skill is from [alchaincyf/huashu-design](https://github.com/alchaincyf/huashu-design) (commit `7dbb879`, v3.6.0), licensed under the [MIT License](https://opensource.org/licenses/MIT). See `skills/huashu-design/LICENSE`. Exception: the demo stickers in `assets/style-specimens/xhs/_kit/stickers/` are licensed under PolyForm Shield 1.0.0; see the `LICENSE.md` in that folder.

The `skills/pm-skills` skill routes to 69 skills and 37 workflows in `vendor/pm-skills`, from [phuryn/pm-skills](https://github.com/phuryn/pm-skills) (commit `9af7bfd`) by Pawel Huryn, licensed under the [MIT License](https://opensource.org/licenses/MIT). See `vendor/pm-skills/LICENSE`. Not vendored: `pm-ai-shipping`, which moved to [phuryn/product-engineering](https://github.com/phuryn/product-engineering).

The `skills/logo-design` skill is from [kaankiziltug/logo-design-skill](https://github.com/kaankiziltug/logo-design-skill) (commit `9e92d67`), licensed under the [MIT License](https://opensource.org/licenses/MIT). See `skills/logo-design/LICENSE`. The logo files in `assets/library/svg/` are trademarks of their respective owners, included for reference only and not covered by the MIT license; see `skills/logo-design/TRADEMARKS.md`. Not vendored: the upstream docs, tests, evals and tools.

The `skills/trailofbits-skills` skill routes to 100 skills in `vendor/trailofbits-skills`, from [trailofbits/skills](https://github.com/trailofbits/skills) (commit `c8b8821`) by [Trail of Bits](https://www.trailofbits.com/), licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). See `vendor/trailofbits-skills/LICENSE`. The vendored files are unmodified; the router's index is adapted from their descriptions and is under the same license.

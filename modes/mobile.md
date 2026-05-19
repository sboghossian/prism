---
mode: mobile
description: a native or near-native app shipped to iOS or Android where touch, permissions, and store constraints are load-bearing
---

# mobile mode

covers apps where the delivery target is a phone or tablet and the constraints — touch targets, OS permissions, app store review, offline tolerance, push notifications — fundamentally shape what you can build. different from a web app because the distribution channel (App Store / Play Store) is a gatekeeper, not a deploy target. the failure mode this prevents: treating mobile as a responsive web build and hitting the wall at launch when you need camera, contacts, background sync, or a 4-week review queue.

## Starter questions

1. **which permissions does this app request at first launch, and what is the fallback if the user denies them?** — *rec: request nothing at launch; ask for each permission in the moment it's needed, with a one-sentence reason inline*
2. **does the core flow work fully offline, partially, or not at all?** — *rec: core read flows work offline; writes queue locally and sync on reconnect — don't block users on connectivity*
3. **is this React Native, Flutter, or native Swift/Kotlin — and why not the other two?** — *rec: React Native if your team writes TypeScript and speed of iteration matters more than frame-perfect animations*
4. **what is the target App Store category, and which top-5 apps in that category will reviewers compare this to?** — *rec: name them; reviewer rejection patterns are category-specific and predictable*
5. **what happens to user data if the app is deleted and reinstalled?** — *rec: critical data is cloud-synced by default; no silent local-only storage without an explicit user choice*

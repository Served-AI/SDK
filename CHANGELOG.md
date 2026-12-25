# Changelog

What changes in the SDK for those who use it. Every version is on [NuGet](https://www.nuget.org/packages/Served.SDK).

## 2026.12.102

### Fixed

- Around 470 calls went to addresses the API doesn't have, among them `client.Registration.TimeRegistrations`, `client.Companies.Customers` and
  `client.Calendar.Agreements`. They go to the right ones now, and a test calls every method and holds its address up against the API's.

### Changed

- What the API never got is marked `[Obsolete]`, with what to use, and goes away in a later version.
- The examples in this documentation are compiled against the SDK.
- `client.Social.Tracking`, `client.Signing.SignAsync` and `client.Compute.Listings.CreateAsync` take what the API asks for.

## 2026.2.1

- This documentation got its own repository.

# State

This directory contains the Cubits that manage state for the Flutter screens.

- `sharer_cubit.dart` tracks selected roommates by member ID, validates
  whole-UZS input, and builds a split preview.

The expense entry screen uses the Cubit when a user selects roommates or requests a preview. The Cubit calls `splitUzs` in `lib/models/expense_split.dart` to calculate each selected roommate’s share.
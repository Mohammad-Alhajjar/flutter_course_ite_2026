# Firestore schema (initial proposal)

The admin pages read these collections. Field names are stable and must match
the models in `lib/features/*/models/`. Collection names and status values are
defined in `lib/core/constants/constants_manager.dart`.

## `books`

| Field | Type | Notes |
| --- | --- | --- |
| `title` | string | Book title. |
| `author` | string | Author name. |
| `isbn` | string | ISBN with or without dashes. Duplicate ISBNs are rejected by the app. |
| `category` | string | Category name. Must match a `categories.name`. |
| `totalCopies` | number | All owned copies. |
| `availableCopies` | number | Copies ready to borrow. Never negative. |
| `borrowFee` | number | Borrowing fee in USD. |
| `borrowCount` | number | Total loans so far. Used for "Most Borrowed Books". |
| `createdAt` | timestamp | Used for "new titles" notifications and "Newest" sorting. |

## Compatibility with existing data

The app also reads simpler documents. A book with only a `name` field is shown
as a title, and counts as one copy. When `categories`, `members`, `borrowings`,
`reservations` or `payments` is empty, the related cards show zeros and the
lists show empty-state text. Collections that are not used by the admin pages,
such as `cars`, are ignored.

## `categories`

| Field | Type | Notes |
| --- | --- | --- |
| `name` | string | Unique category name. |

## `members`

| Field | Type | Notes |
| --- | --- | --- |
| `name` | string | Full name. |
| `email` | string | Optional. |
| `phone` | string | Optional. |
| `status` | string | `active` or `suspended`. Missing status counts as `active`. |
| `createdAt` | timestamp | Registration date. |

Loans, fines and current loans in the member profile are calculated from the
`borrowings` collection by `memberId`.

## `borrowings`

| Field | Type | Notes |
| --- | --- | --- |
| `bookId` | string | ID of the book document. |
| `bookTitle` | string | Title shown in tables. |
| `memberId` | string | ID of the member document. |
| `memberName` | string | Name shown in tables. |
| `status` | string | `pending`, `active`, `returned`, or `overdue`. |
| `fee` | number | Borrowing fee in USD. |
| `latePenalty` | number | Late return penalty in USD. |
| `createdAt` | timestamp | Request date. Used by Recent Activity. |
| `borrowedAt` | timestamp | Date the copy was issued. Set when a request is approved. |
| `dueDate` | timestamp | Due date. Set to `borrowedAt` + 14 days when a request is approved. |
| `returnedAt` | timestamp | Return date. Set when a return is registered. |

Approve puts the loan in `active`, decreases `availableCopies` and increases
`borrowCount` in one transaction. It fails when no copy is available. Reject
deletes the pending request. Register return sets `status` to `returned`,
stores `returnedAt`, adds a late penalty of $1.00 per late day (stored in
`latePenalty`), and returns the copy to stock. Both actions are transactional.

Revenue counts `fee + latePenalty` of borrowings with status `returned` and a
`returnedAt` date inside the selected range.

## `reservations`

| Field | Type | Notes |
| --- | --- | --- |
| `memberId` | string | ID of the member document. |
| `memberName` | string | Name shown in tables. |
| `bookId` | string | ID of the book document. |
| `bookTitle` | string | Title shown in tables. |
| `status` | string | `pending`, `ready`, `completed`, or `cancelled`. |
| `expiresAt` | timestamp | Date the reservation expires. |
| `createdAt` | timestamp | Request date. Used to rank the queue. |

The queue number is calculated per book from the request date. Approve changes
`pending` to `ready`. Mark completed changes `ready` to `completed`.

## `payments`

| Field | Type | Notes |
| --- | --- | --- |
| `memberId` | string | ID of the member document. |
| `memberName` | string | Name shown in tables. |
| `bookTitle` | string | Related book title. |
| `type` | string | `borrowing_fee` or `late_penalty`. |
| `amount` | number | Amount in USD. |
| `method` | string | Payment method label, for example `University Card`. |
| `status` | string | `paid`, `pending`, or `failed`. |
| `createdAt` | timestamp | Transaction date. |

## Composite indexes

The dashboard shows a clear error message with a retry button when an index is
missing. These indexes may be needed when borrowings exist:

- `borrowings`: `status` ASC, `returnedAt` ASC
- `borrowings`: `status` ASC, `dueDate` ASC

The list pages read collections with a limit and filter the loaded documents in
the app. This keeps older documents that miss new optional fields visible.

## Security rules

Client-side checks are not security. Add Firestore Security Rules before
production use, so only admin accounts can read and write these collections.
The pages write to `books`, `members` and `borrowings`, so write rules must
allow signed-in admins.

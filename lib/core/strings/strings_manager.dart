/// Localization key constants. Every key must exist in both
/// `assets/translations/en-US.json` and `assets/translations/ar-SA.json`.
class StringsManager {
  const StringsManager._();

  // Brand and shell.
  static const String brand = 'brand';
  static const String university = 'university';
  static const String adminName = 'admin.name';
  static const String adminRole = 'admin.role';
  static const String adminInitials = 'admin.initials';

  static const String navDashboard = 'nav.dashboard';
  static const String navBooks = 'nav.books';
  static const String navMembers = 'nav.members';
  static const String navBorrowings = 'nav.borrowings';
  static const String navReservations = 'nav.reservations';
  static const String navReports = 'nav.reports';
  static const String navHelp = 'nav.help';
  static const String navSettings = 'nav.settings';
  static const String navProfile = 'nav.profile';
  static const String navLogout = 'nav.logout';
  static const String navPrimaryLabel = 'nav.primary_label';
  static const String navUtilityLabel = 'nav.utility_label';
  static const String navToggleSidebar = 'nav.toggle_sidebar';
  static const String navOpenMenu = 'nav.open_menu';
  static const String navCloseMenu = 'nav.close_menu';

  static const String breadcrumbLabel = 'header.breadcrumb_label';
  static const String headerSearchPlaceholder = 'header.search_placeholder';
  static const String headerSearchLabel = 'header.search_label';
  static const String headerSwitchLanguage = 'header.switch_language';
  static const String headerToggleTheme = 'header.toggle_theme';
  static const String headerThemeLight = 'header.theme_light';
  static const String headerThemeDark = 'header.theme_dark';
  static const String headerNotifications = 'header.notifications';

  static const String actionRetry = 'actions.retry';
  static const String actionRefresh = 'actions.refresh';
  static const String actionExportSummary = 'actions.export_summary';

  static const String messageSectionUnavailable =
      'messages.section_unavailable';
  static const String messageSearchUnavailable = 'messages.search_unavailable';
  static const String messageSummaryCopied = 'messages.summary_copied';
  static const String messageSummaryCopyFailed = 'messages.summary_copy_failed';

  // Shared actions and labels.
  static const String commonCancel = 'common.cancel';
  static const String commonClose = 'common.close';
  static const String commonNotAvailable = 'common.not_available';

  // Dashboard page.
  static const String dashboardTitle = 'dashboard.title';
  static const String dashboardSubtitle = 'dashboard.subtitle';
  static const String dashboardDateRangeLabel = 'dashboard.date_range_label';
  static const String rangeLast30Days = 'dashboard.range.last_30_days';
  static const String rangeFallSemester = 'dashboard.range.fall_semester';
  static const String rangeAcademicYear = 'dashboard.range.academic_year';

  static const String kpiTotalBooks = 'dashboard.kpi.total_books';
  static const String kpiTitlesOwned = 'dashboard.kpi.titles_owned';
  static const String kpiTotalMembers = 'dashboard.kpi.total_members';
  static const String kpiActiveMembers = 'dashboard.kpi.active_members';
  static const String kpiActiveBorrowings = 'dashboard.kpi.active_borrowings';
  static const String kpiPendingRequests = 'dashboard.kpi.pending_requests';
  static const String kpiOverdueBooks = 'dashboard.kpi.overdue_books';
  static const String kpiOverdueRate = 'dashboard.kpi.overdue_rate';
  static const String kpiAvailableCopies = 'dashboard.kpi.available_copies';
  static const String kpiInStock = 'dashboard.kpi.in_stock';
  static const String kpiTotalRevenue = 'dashboard.kpi.total_revenue';
  static const String kpiFeesAndFines = 'dashboard.kpi.fees_and_fines';

  static const String chartBorrowingsTitle =
      'dashboard.charts.borrowings_title';
  static const String chartBorrowingsSubtitle =
      'dashboard.charts.borrowings_subtitle';
  static const String chartAveragePerMonth =
      'dashboard.charts.average_per_month';
  static const String chartBorrowingsSemantics =
      'dashboard.charts.borrowings_semantics';
  static const String chartCategoriesTitle =
      'dashboard.charts.categories_title';
  static const String chartTitles = 'dashboard.charts.titles';
  static const String chartCategoryOther = 'dashboard.charts.category_other';
  static const String chartCategoriesSemantics =
      'dashboard.charts.categories_semantics';
  static const String chartRevenueTitle = 'dashboard.charts.revenue_title';
  static const String chartRevenueSubtitle =
      'dashboard.charts.revenue_subtitle';
  static const String chartRevenueTotal = 'dashboard.charts.revenue_total';
  static const String chartRevenueSemantics =
      'dashboard.charts.revenue_semantics';
  static const String chartCategoriesEmpty =
      'dashboard.charts.categories_empty';

  static const String activityTitle = 'dashboard.activity.title';
  static const String activitySubtitle = 'dashboard.activity.subtitle';
  static const String activityViewAll = 'dashboard.activity.view_all';
  static const String activityEmpty = 'dashboard.activity.empty';
  static const String columnMember = 'dashboard.activity.columns.member';
  static const String columnActivity = 'dashboard.activity.columns.activity';
  static const String columnBookTitle = 'dashboard.activity.columns.book_title';
  static const String columnDate = 'dashboard.activity.columns.date';
  static const String columnStatus = 'dashboard.activity.columns.status';

  static const String dueTitle = 'dashboard.due.title';
  static const String dueWindow = 'dashboard.due.window';
  static const String dueEmpty = 'dashboard.due.empty';

  static const String popularTitle = 'dashboard.popular.title';
  static const String popularLoans = 'dashboard.popular.loans';
  static const String popularEmpty = 'dashboard.popular.empty';

  static const String notificationsTitle = 'dashboard.notifications.title';
  static const String notificationsEmpty = 'dashboard.notifications.empty';
  static const String notificationsOverdue = 'dashboard.notifications.overdue';
  static const String notificationsAddedBooks =
      'dashboard.notifications.added_books';
  static const String notificationsPending = 'dashboard.notifications.pending';

  // Activity types and borrowing statuses.
  static const String activityBorrowed = 'activity.borrowed';
  static const String activityReturned = 'activity.returned';
  static const String activityRequested = 'activity.requested';
  static const String activityOverdue = 'activity.overdue';

  static const String statusPending = 'status.pending';
  static const String statusActive = 'status.active';
  static const String statusCompleted = 'status.completed';
  static const String statusOverdue = 'status.overdue';

  // Books page.
  static const String booksTitle = 'books.title';
  static const String booksSubtitle = 'books.subtitle';
  static const String booksAdd = 'books.add';
  static const String booksEdit = 'books.edit';
  static const String booksStatTotalBooks = 'books.stat.total_books';
  static const String booksStatAvailableCopies = 'books.stat.available_copies';
  static const String booksStatBorrowedCopies = 'books.stat.borrowed_copies';
  static const String booksStatOutOfStock = 'books.stat.out_of_stock';
  static const String booksSearchHint = 'books.filter.search_hint';
  static const String booksFilterCategoryLabel = 'books.filter.category_label';
  static const String booksFilterAllCategories = 'books.filter.all_categories';
  static const String booksFilterAvailabilityLabel =
      'books.filter.availability_label';
  static const String booksFilterAllAvailability =
      'books.filter.all_availability';
  static const String booksFilterSortLabel = 'books.filter.sort_label';
  static const String booksSortPopularity = 'books.filter.sort_popularity';
  static const String booksSortTitle = 'books.filter.sort_title';
  static const String booksSortNewest = 'books.filter.sort_newest';
  static const String booksFilterClear = 'books.filter.clear';
  static const String booksAvailabilityAvailable =
      'books.availability.available';
  static const String booksAvailabilityPartial = 'books.availability.partial';
  static const String booksAvailabilityUnavailable =
      'books.availability.unavailable';
  static const String booksColumnBook = 'books.columns.book';
  static const String booksColumnAuthor = 'books.columns.author';
  static const String booksColumnIsbn = 'books.columns.isbn';
  static const String booksColumnCategory = 'books.columns.category';
  static const String booksColumnCopies = 'books.columns.copies';
  static const String booksColumnFee = 'books.columns.fee';
  static const String booksColumnStatus = 'books.columns.status';
  static const String booksColumnActions = 'books.columns.actions';
  static const String booksActionViewDetails = 'books.actions.view_details';
  static const String booksActionEdit = 'books.actions.edit';
  static const String booksActionDelete = 'books.actions.delete';
  static const String booksShowingRange = 'books.pagination.showing';
  static const String booksPerPageLabel = 'books.pagination.per_page_label';
  static const String booksPerPage = 'books.pagination.per_page';
  static const String booksPrevious = 'books.pagination.previous';
  static const String booksNext = 'books.pagination.next';
  static const String booksEmpty = 'books.empty';
  static const String booksFormTitleNew = 'books.form.title_new';
  static const String booksFormTitleEdit = 'books.form.title_edit';
  static const String booksFormSubtitle = 'books.form.subtitle';
  static const String booksFormFieldTitle = 'books.form.field_title';
  static const String booksFormFieldTitleHint = 'books.form.field_title_hint';
  static const String booksFormFieldAuthor = 'books.form.field_author';
  static const String booksFormFieldIsbn = 'books.form.field_isbn';
  static const String booksFormFieldCategory = 'books.form.field_category';
  static const String booksFormFieldCategoryHint =
      'books.form.field_category_hint';
  static const String booksFormFieldTotal = 'books.form.field_total';
  static const String booksFormFieldFee = 'books.form.field_fee';
  static const String booksFormSave = 'books.form.save';
  static const String booksDetailTitle = 'books.detail.title';
  static const String booksDetailAuthor = 'books.detail.author';
  static const String booksDetailCategory = 'books.detail.category';
  static const String booksDetailIsbn = 'books.detail.isbn';
  static const String booksDetailCopies = 'books.detail.copies';
  static const String booksDetailBorrowed = 'books.detail.borrowed';
  static const String booksDetailFee = 'books.detail.fee';
  static const String booksDetailLoans = 'books.detail.loans';
  static const String booksDetailAdded = 'books.detail.added';
  static const String booksErrorTitleRequired = 'books.errors.title_required';
  static const String booksErrorIsbnInvalid = 'books.errors.isbn_invalid';
  static const String booksErrorIsbnDuplicate = 'books.errors.isbn_duplicate';
  static const String booksErrorTotalInvalid = 'books.errors.total_invalid';
  static const String booksErrorFeeInvalid = 'books.errors.fee_invalid';
  static const String booksMessageSaved = 'books.messages.saved';
  static const String booksMessageDeleted = 'books.messages.deleted';
  static const String booksConfirmDeleteTitle = 'books.confirm_delete.title';
  static const String booksConfirmDeleteMessage =
      'books.confirm_delete.message';
  static const String booksConfirmDeleteAction = 'books.confirm_delete.action';

  // Members page.
  static const String membersTitle = 'members.title';
  static const String membersSubtitle = 'members.subtitle';
  static const String membersAdd = 'members.add';
  static const String membersStatTotal = 'members.stat.total';
  static const String membersStatActive = 'members.stat.active';
  static const String membersStatSuspended = 'members.stat.suspended';
  static const String membersStatNewThisMonth = 'members.stat.new_this_month';
  static const String membersSearchHint = 'members.filter.search_hint';
  static const String membersFilterStatusLabel = 'members.filter.status_label';
  static const String membersFilterAllStatuses = 'members.filter.all_statuses';
  static const String membersFilterDateHint = 'members.filter.date_hint';
  static const String membersFilterClearDate = 'members.filter.clear_date';
  static const String membersStatusActive = 'members.status.active';
  static const String membersStatusSuspended = 'members.status.suspended';
  static const String membersColumnMember = 'members.columns.member';
  static const String membersColumnContact = 'members.columns.contact';
  static const String membersColumnRegistered = 'members.columns.registered';
  static const String membersColumnLoans = 'members.columns.loans';
  static const String membersColumnFines = 'members.columns.fines';
  static const String membersColumnStatus = 'members.columns.status';
  static const String membersColumnActions = 'members.columns.actions';
  static const String membersActionSuspend = 'members.actions.suspend';
  static const String membersActionActivate = 'members.actions.activate';
  static const String membersActionEditInfo = 'members.actions.edit_info';
  static const String membersActionSuspendAccount =
      'members.actions.suspend_account';
  static const String membersActionActivateAccount =
      'members.actions.activate_account';
  static const String membersProfileTotalBorrowings =
      'members.profile.total_borrowings';
  static const String membersProfileOutstandingFees =
      'members.profile.outstanding_fees';
  static const String membersProfileCurrentlyBorrowed =
      'members.profile.currently_borrowed';
  static const String membersProfileNoCurrentLoans =
      'members.profile.no_current_loans';
  static const String membersProfileDueDate = 'members.profile.due_date';
  static const String membersEmpty = 'members.empty';
  static const String membersFormTitleNew = 'members.form.title_new';
  static const String membersFormTitleEdit = 'members.form.title_edit';
  static const String membersFormName = 'members.form.name';
  static const String membersFormEmail = 'members.form.email';
  static const String membersFormPhone = 'members.form.phone';
  static const String membersFormStatus = 'members.form.status';
  static const String membersFormSave = 'members.form.save';
  static const String membersErrorNameRequired = 'members.errors.name_required';
  static const String membersErrorEmailInvalid = 'members.errors.email_invalid';
  static const String membersMessageSaved = 'members.messages.saved';
  static const String membersMessageStatusUpdated =
      'members.messages.status_updated';
  static const String membersConfirmSuspendTitle =
      'members.confirm_suspend.title';
  static const String membersConfirmSuspendMessage =
      'members.confirm_suspend.message';
  static const String membersConfirmActivateTitle =
      'members.confirm_activate.title';
  static const String membersConfirmActivateMessage =
      'members.confirm_activate.message';

  // Borrowings page.
  static const String borrowingsTitle = 'borrowings.title';
  static const String borrowingsSubtitle = 'borrowings.subtitle';
  static const String borrowingsStatPending = 'borrowings.stat.pending';
  static const String borrowingsStatActive = 'borrowings.stat.active';
  static const String borrowingsStatReturned = 'borrowings.stat.returned';
  static const String borrowingsStatOverdue = 'borrowings.stat.overdue';
  static const String borrowingsTabPending = 'borrowings.tabs.pending';
  static const String borrowingsTabActive = 'borrowings.tabs.active';
  static const String borrowingsTabReturned = 'borrowings.tabs.returned';
  static const String borrowingsTabOverdue = 'borrowings.tabs.overdue';
  static const String borrowingsColumnId = 'borrowings.columns.id';
  static const String borrowingsColumnMember = 'borrowings.columns.member';
  static const String borrowingsColumnBook = 'borrowings.columns.book';
  static const String borrowingsColumnDue = 'borrowings.columns.due';
  static const String borrowingsColumnFee = 'borrowings.columns.fee';
  static const String borrowingsColumnStatus = 'borrowings.columns.status';
  static const String borrowingsColumnActions = 'borrowings.columns.actions';
  static const String borrowingsDueInDays = 'borrowings.due.in_days';
  static const String borrowingsDaysLeft = 'borrowings.due.days_left';
  static const String borrowingsDaysOverdue = 'borrowings.due.days_overdue';
  static const String borrowingsDueToday = 'borrowings.due.due_today';
  static const String borrowingsActionApprove = 'borrowings.actions.approve';
  static const String borrowingsActionReject = 'borrowings.actions.reject';
  static const String borrowingsActionConfirmReturn =
      'borrowings.actions.confirm_return';
  static const String borrowingsActionRegisterReturn =
      'borrowings.actions.register_return';
  static const String borrowingsActionApproveRequest =
      'borrowings.actions.approve_request';
  static const String borrowingsActionRejectRequest =
      'borrowings.actions.reject_request';
  static const String borrowingsDetailTitle = 'borrowings.detail.title';
  static const String borrowingsDetailMember = 'borrowings.detail.member';
  static const String borrowingsDetailBook = 'borrowings.detail.book';
  static const String borrowingsDetailBorrowDate =
      'borrowings.detail.borrow_date';
  static const String borrowingsDetailExpectedReturn =
      'borrowings.detail.expected_return';
  static const String borrowingsDetailFee = 'borrowings.detail.fee';
  static const String borrowingsDetailPenalty = 'borrowings.detail.penalty';
  static const String borrowingsTimelineTitle = 'borrowings.timeline.title';
  static const String borrowingsTimelineEmpty = 'borrowings.timeline.empty';
  static const String borrowingsTimelineRequest = 'borrowings.timeline.request';
  static const String borrowingsTimelineApproved =
      'borrowings.timeline.approved';
  static const String borrowingsTimelineReturned =
      'borrowings.timeline.returned';
  static const String borrowingsEmpty = 'borrowings.empty';
  static const String borrowingsConfirmApproveTitle =
      'borrowings.confirm_approve.title';
  static const String borrowingsConfirmApproveMessage =
      'borrowings.confirm_approve.message';
  static const String borrowingsConfirmRejectTitle =
      'borrowings.confirm_reject.title';
  static const String borrowingsConfirmRejectMessage =
      'borrowings.confirm_reject.message';
  static const String borrowingsConfirmReturnTitle =
      'borrowings.confirm_return.title';
  static const String borrowingsConfirmReturnMessage =
      'borrowings.confirm_return.message';
  static const String borrowingsMessageApproved =
      'borrowings.messages.approved';
  static const String borrowingsMessageRejected =
      'borrowings.messages.rejected';
  static const String borrowingsMessageReturned =
      'borrowings.messages.returned';
  static const String borrowingsErrorNoCopies = 'borrowings.errors.no_copies';
  static const String borrowingsErrorNotPending =
      'borrowings.errors.not_pending';
  static const String borrowingsErrorAlreadyReturned =
      'borrowings.errors.already_returned';
  static const String borrowingsErrorNotFound = 'borrowings.errors.not_found';

  // Reservations and payments page.
  static const String reservationsTitle = 'reservations.title';
  static const String reservationsSubtitle = 'reservations.subtitle';
  static const String reservationsTabReservations =
      'reservations.tabs.reservations';
  static const String reservationsTabPayments = 'reservations.tabs.payments';
  static const String reservationsStatTotal = 'reservations.stat.total';
  static const String reservationsStatPending = 'reservations.stat.pending';
  static const String reservationsStatReady = 'reservations.stat.ready';
  static const String reservationsStatCancelled = 'reservations.stat.cancelled';
  static const String reservationsQueueTitle = 'reservations.queue_title';
  static const String reservationsColumnId = 'reservations.columns.id';
  static const String reservationsColumnMember = 'reservations.columns.member';
  static const String reservationsColumnBook = 'reservations.columns.book';
  static const String reservationsColumnExpires =
      'reservations.columns.expires';
  static const String reservationsColumnQueue = 'reservations.columns.queue';
  static const String reservationsColumnStatus = 'reservations.columns.status';
  static const String reservationsColumnActions =
      'reservations.columns.actions';
  static const String reservationsStatusPending = 'reservations.status.pending';
  static const String reservationsStatusReady = 'reservations.status.ready';
  static const String reservationsStatusCompleted =
      'reservations.status.completed';
  static const String reservationsStatusCancelled =
      'reservations.status.cancelled';
  static const String reservationsActionApprove =
      'reservations.actions.approve';
  static const String reservationsActionComplete =
      'reservations.actions.complete';
  static const String reservationsEmpty = 'reservations.empty';
  static const String reservationsMessageApproved =
      'reservations.messages.approved';
  static const String reservationsMessageCompleted =
      'reservations.messages.completed';
  static const String reservationsErrorNotPending =
      'reservations.errors.not_pending';
  static const String reservationsErrorNotReady =
      'reservations.errors.not_ready';
  static const String reservationsErrorNotFound =
      'reservations.errors.not_found';

  static const String paymentsTitle = 'payments.title';
  static const String paymentsExport = 'payments.export';
  static const String paymentsStatTotalRevenue = 'payments.stat.total_revenue';
  static const String paymentsStatBorrowingFees =
      'payments.stat.borrowing_fees';
  static const String paymentsStatLatePenalties =
      'payments.stat.late_penalties';
  static const String paymentsStatPending = 'payments.stat.pending';
  static const String paymentsColumnId = 'payments.columns.id';
  static const String paymentsColumnMember = 'payments.columns.member';
  static const String paymentsColumnType = 'payments.columns.type';
  static const String paymentsColumnAmount = 'payments.columns.amount';
  static const String paymentsColumnMethod = 'payments.columns.method';
  static const String paymentsColumnStatus = 'payments.columns.status';
  static const String paymentsColumnReceipt = 'payments.columns.receipt';
  static const String paymentsTypeBorrowingFee = 'payments.types.borrowing_fee';
  static const String paymentsTypeLatePenalty = 'payments.types.late_penalty';
  static const String paymentsTypeOther = 'payments.types.other';
  static const String paymentsStatusPaid = 'payments.status.paid';
  static const String paymentsStatusPending = 'payments.status.pending';
  static const String paymentsStatusFailed = 'payments.status.failed';
  static const String paymentsReceiptView = 'payments.receipt.view';
  static const String paymentsReceiptAwaiting = 'payments.receipt.awaiting';
  static const String paymentsReceiptDeclined = 'payments.receipt.declined';
  static const String paymentsReceiptTitle = 'payments.receipt.title';
  static const String paymentsReceiptMember = 'payments.receipt.member';
  static const String paymentsReceiptBook = 'payments.receipt.book';
  static const String paymentsReceiptType = 'payments.receipt.type';
  static const String paymentsReceiptAmount = 'payments.receipt.amount';
  static const String paymentsEmpty = 'payments.empty';
  static const String paymentsMessageExported = 'payments.messages.exported';
  static const String paymentsMessageExportFailed =
      'payments.messages.export_failed';

  // Reports page.
  static const String reportsTitle = 'reports.title';
  static const String reportsSubtitle = 'reports.subtitle';
  static const String reportsFilterRange = 'reports.filter.range';
  static const String reportsRangeLast30 = 'reports.filter.range_last_30';
  static const String reportsRangeFall = 'reports.filter.range_fall';
  static const String reportsRangeYear = 'reports.filter.range_year';
  static const String reportsFilterStart = 'reports.filter.start';
  static const String reportsFilterEnd = 'reports.filter.end';
  static const String reportsFilterCategory = 'reports.filter.category';
  static const String reportsFilterType = 'reports.filter.type';
  static const String reportsFilterTypeAll = 'reports.filter.type_all';
  static const String reportsCategoryCirculation =
      'reports.categories.circulation';
  static const String reportsCategoryFinancial = 'reports.categories.financial';
  static const String reportsCategoryMembers = 'reports.categories.members';
  static const String reportsKpiTotalBorrowings =
      'reports.kpi.total_borrowings';
  static const String reportsKpiTotalReturns = 'reports.kpi.total_returns';
  static const String reportsKpiAvgDuration = 'reports.kpi.avg_duration';
  static const String reportsKpiAvgDays = 'reports.kpi.avg_days';
  static const String reportsKpiOverdueRate = 'reports.kpi.overdue_rate';
  static const String reportsKpiTotalRevenue = 'reports.kpi.total_revenue';
  static const String reportsKpiActiveMembers = 'reports.kpi.active_members';
  static const String reportsChartBorrowingsTitle =
      'reports.charts.borrowings_title';
  static const String reportsLegendBorrowed = 'reports.charts.legend_borrowed';
  static const String reportsLegendReturned = 'reports.charts.legend_returned';
  static const String reportsChartSemantics = 'reports.charts.semantics';
  static const String reportsChartPopularTitle = 'reports.charts.popular_title';
  static const String reportsChartPopularEmpty = 'reports.charts.popular_empty';
  static const String reportsGeneratedTitle = 'reports.generated.title';
  static const String reportsColumnName = 'reports.columns.name';
  static const String reportsColumnCategory = 'reports.columns.category';
  static const String reportsColumnDate = 'reports.columns.date';
  static const String reportsColumnPeriod = 'reports.columns.period';
  static const String reportsColumnStatus = 'reports.columns.status';
  static const String reportsColumnActions = 'reports.columns.actions';
  static const String reportsStatusReady = 'reports.status.ready';
  static const String reportsNameCirculation = 'reports.names.circulation';
  static const String reportsNameRevenue = 'reports.names.revenue';
  static const String reportsNameOverdue = 'reports.names.overdue';
  static const String reportsNameMembers = 'reports.names.members';
  static const String reportsActionView = 'reports.actions.view';
  static const String reportsActionCsv = 'reports.actions.csv';
  static const String reportsCsvColumn = 'reports.csv.column';
  static const String reportsCsvValue = 'reports.csv.value';
  static const String reportsEmpty = 'reports.empty';
  static const String reportsErrorRangeInvalid = 'reports.errors.range_invalid';
  static const String reportsMessageCsvCopied = 'reports.messages.csv_copied';
  static const String reportsMessageCsvFailed = 'reports.messages.csv_failed';

  // States and errors.
  static const String stateLoading = 'states.loading';
  static const String stateErrorTitle = 'states.error_title';
  static const String statesLoadingGeneric = 'states.loading_generic';
  static const String stateErrorGeneric = 'states.error_generic';

  static const String errorNetwork = 'errors.network';
  static const String errorPermission = 'errors.permission';
  static const String errorIndexRequired = 'errors.index_required';
  static const String errorUnexpected = 'errors.unexpected';

  /// Month translation keys, index 0 = January.
  static const List<String> monthKeys = <String>[
    'months.jan',
    'months.feb',
    'months.mar',
    'months.apr',
    'months.may',
    'months.jun',
    'months.jul',
    'months.aug',
    'months.sep',
    'months.oct',
    'months.nov',
    'months.dec',
  ];
}

import 'package:flutter/foundation.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/strings/strings_manager.dart';
import '../models/library_member.dart';
import '../services/members_service.dart';

/// View model for the members page.
class MembersProvider extends ChangeNotifier {
  MembersProvider(this._service);

  final MembersService _service;

  List<LibraryMember> _members = const <LibraryMember>[];
  bool _hasLoaded = false;
  bool _isLoading = false;
  bool _isSaving = false;
  bool _disposed = false;
  AppException? _error;

  String _searchQuery = '';
  MemberStatus? _statusFilter;
  DateTime? _registeredOn;
  String? _selectedMemberId;

  bool get hasLoaded => _hasLoaded;
  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
  AppException? get error => _error;
  String get searchQuery => _searchQuery;
  MemberStatus? get statusFilter => _statusFilter;
  DateTime? get registeredOn => _registeredOn;

  bool get hasActiveFilters =>
      _searchQuery.trim().isNotEmpty ||
      _statusFilter != null ||
      _registeredOn != null;

  int get totalMembers => _members.length;

  int get activeMembers =>
      _members.where((LibraryMember member) => member.isActive).length;

  int get suspendedMembers => totalMembers - activeMembers;

  int get newThisMonth {
    final DateTime now = DateTime.now();
    return _members.where((LibraryMember member) {
      final DateTime? created = member.createdAt;
      return created != null &&
          created.year == now.year &&
          created.month == now.month;
    }).length;
  }

  List<LibraryMember> get filteredMembers {
    final String query = _searchQuery.trim().toLowerCase();
    final DateTime? date = _registeredOn;
    return _members.where((LibraryMember member) {
      if (_statusFilter != null && member.status != _statusFilter) {
        return false;
      }
      if (date != null) {
        final DateTime? created = member.createdAt;
        if (created == null ||
            created.year != date.year ||
            created.month != date.month ||
            created.day != date.day) {
          return false;
        }
      }
      if (query.isEmpty) {
        return true;
      }
      return member.name.toLowerCase().contains(query) ||
          member.email.toLowerCase().contains(query) ||
          member.phone.toLowerCase().contains(query);
    }).toList();
  }

  LibraryMember? get selectedMember {
    final List<LibraryMember> filtered = filteredMembers;
    if (filtered.isEmpty) {
      return null;
    }
    for (final LibraryMember member in filtered) {
      if (member.id == _selectedMemberId) {
        return member;
      }
    }
    return filtered.first;
  }

  Future<void> load() => _fetch();

  Future<void> retry() => _fetch();

  Future<void> _fetch() async {
    if (_isLoading) {
      return;
    }
    _isLoading = true;
    _error = null;
    _notify();
    try {
      await _readAll();
      _hasLoaded = true;
    } on AppException catch (error) {
      _error = error;
    } catch (error) {
      _error = AppException.unexpected(error);
    } finally {
      _isLoading = false;
      _notify();
    }
  }

  Future<void> _readAll() async {
    _members = await _service.getMembers();
  }

  void setSearch(String value) {
    if (_searchQuery == value) {
      return;
    }
    _searchQuery = value;
    _notify();
  }

  void setStatusFilter(MemberStatus? value) {
    if (_statusFilter == value) {
      return;
    }
    _statusFilter = value;
    _notify();
  }

  void setRegisteredOn(DateTime? value) {
    if (_registeredOn == value) {
      return;
    }
    _registeredOn = value;
    _notify();
  }

  void clearFilters() {
    _searchQuery = '';
    _statusFilter = null;
    _registeredOn = null;
    _notify();
  }

  void selectMember(String id) {
    if (_selectedMemberId == id) {
      return;
    }
    _selectedMemberId = id;
    _notify();
  }

  /// Validates and saves a member. Returns a translation key on failure, or
  /// null on success.
  Future<String?> saveMember(MemberInput input) async {
    if (_isSaving) {
      return null;
    }
    final String name = input.name.trim();
    if (name.isEmpty) {
      return StringsManager.membersErrorNameRequired;
    }
    final String email = input.email.trim();
    if (email.isNotEmpty && !_validEmail(email)) {
      return StringsManager.membersErrorEmailInvalid;
    }

    _isSaving = true;
    _notify();
    try {
      LibraryMember? existing;
      if (input.id != null) {
        for (final LibraryMember member in _members) {
          if (member.id == input.id) {
            existing = member;
            break;
          }
        }
      }
      final LibraryMember member = LibraryMember(
        id: existing?.id ?? '',
        name: name,
        email: email,
        phone: input.phone.trim(),
        status: input.status,
        createdAt: existing?.createdAt,
      );
      await _service.saveMember(member);
      await _readAll();
      return null;
    } on AppException catch (error) {
      return error.messageKey;
    } catch (error) {
      return StringsManager.errorUnexpected;
    } finally {
      _isSaving = false;
      _notify();
    }
  }

  /// Suspends an active member or activates a suspended one. Returns a
  /// translation key on failure, or null on success.
  Future<String?> toggleStatus(LibraryMember member) async {
    if (_isSaving) {
      return null;
    }
    final MemberStatus next = member.isActive
        ? MemberStatus.suspended
        : MemberStatus.active;
    _isSaving = true;
    _notify();
    try {
      await _service.setStatus(member.id, next);
      await _readAll();
      return null;
    } on AppException catch (error) {
      return error.messageKey;
    } catch (error) {
      return StringsManager.errorUnexpected;
    } finally {
      _isSaving = false;
      _notify();
    }
  }

  bool _validEmail(String value) =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value);

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

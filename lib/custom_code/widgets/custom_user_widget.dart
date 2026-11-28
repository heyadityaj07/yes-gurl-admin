// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom widgets

import 'dart:async';

import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';

import '/components/showblockusercomponent_widget.dart';
import '/components/showdisconnectedusercomponent_widget.dart';
import '/components/showreadytomeetcomponent_widget.dart';
import '/components/showreportcomponent_widget.dart';
import '/components/wemetdialog_widget.dart';

import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:google_fonts/google_fonts.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Page size for pagination
// ─────────────────────────────────────────────────────────────────────────────
const int _kPageSize = 12;

class CustomUserWidget extends StatefulWidget {
  const CustomUserWidget({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<CustomUserWidget> createState() => _CustomUserWidgetState();
}

class _CustomUserWidgetState extends State<CustomUserWidget>
    with SingleTickerProviderStateMixin {
  // ── Firebase listener ────────────────────────────────────────────────────────
  StreamSubscription<List<UserRecord>>? _userSub;

  /// Cached list straight from Firestore (all users, unsorted for search).
  List<UserRecord> _allUsers = [];

  /// True only while we are waiting for the FIRST Firestore event.
  bool _isLoading = true;

  /// Set if Firestore emits an error.
  Object? _fetchError;

  // ── Search ──────────────────────────────────────────────────────────────────
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  // ── Pagination ───────────────────────────────────────────────────────────────
  int _currentPage = 0;
  bool _isChangingPage = false;

  // ── Scroll ───────────────────────────────────────────────────────────────────
  final ScrollController _scrollController = ScrollController();

  // ── Shimmer animation (page-change skeleton) ──────────────────────────────
  late final AnimationController _shimmerController;

  // ── Temp state used by action buttons ────────────────────────────────────────
  List<ChatRecord>? _chats;
  List<ReportRecord>? _reports;
  List<ReportRecord>? _reportsUser;
  List<ReportRecord>? _report;
  List<ReportRecord>? _usersReported;
  List<ChatRecord>? _readyChat;
  ChatRecord? _chat;
  List<DocumentReference> _userList = [];
  int _index = 0;
  final Set<String> _updatingSuperUsers = {};

  // ─────────────────────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();

    // Shimmer controller for page-change skeleton
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    // Subscribe to the Firestore collection once and keep the stream alive.
    // Only setState when data actually changes — no redundant rebuilds.
    _userSub = queryUserRecord(
      queryBuilder: (q) => q.orderBy('created_time', descending: true),
    ).listen(
      (users) {
        if (!mounted) return;
        setState(() {
          _allUsers = users.where((u) => u.uid != currentUserUid).toList();
          _isLoading = false;
          _fetchError = null;
        });
      },
      onError: (Object err) {
        if (!mounted) return;
        setState(() {
          _fetchError = err;
          _isLoading = false;
        });
      },
    );
  }

  @override
  void dispose() {
    _userSub?.cancel();
    _shimmerController.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // ─────────────────────────────────────────────────────────────────────────────

  void _scrollToTop() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  Future<void> _goToPage(int delta) async {
    if (_isChangingPage) return;
    setState(() {
      _isChangingPage = true;
      _currentPage += delta;
    });
    _scrollToTop();
    await Future.delayed(const Duration(milliseconds: 300));
    if (mounted) setState(() => _isChangingPage = false);
  }

  void _addToUserList(DocumentReference ref) {
    _userList.add(ref);
  }

  Future<void> _setSuperUser(UserRecord user, bool value) async {
    final userPath = user.reference.path;
    setState(() => _updatingSuperUsers.add(userPath));
    try {
      await user.reference.update(createUserRecordData(superUser: value));
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not update superuser status.')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _updatingSuperUsers.remove(userPath));
      }
    }
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Build
  // ─────────────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header: title + search ─────────────────────────────────
            Padding(
              padding:
                  const EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 55.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                        10.0, 10.0, 0.0, 0.0),
                    child: Text(
                      'users',
                      style: FlutterFlowTheme.of(context).displaySmall.override(
                            font: GoogleFonts.outfit(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .displaySmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .displaySmall
                                  .fontStyle,
                            ),
                            fontSize: 37.0,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ),
                  // ── Search field ──────────────────────────────────────
                  SizedBox(
                    width: 400.0,
                    child: TextFormField(
                      controller: _searchController,
                      focusNode: _searchFocusNode,
                      onChanged: (_) => EasyDebounce.debounce(
                        '_customUserWidget_search',
                        Duration.zero,
                        () {
                          setState(() => _currentPage = 0);
                          _scrollToTop();
                        },
                      ),
                      autofocus: false,
                      obscureText: false,
                      decoration: InputDecoration(
                        isDense: false,
                        labelStyle:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                ),
                        hintText: 'search',
                        hintStyle:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).primaryText,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(24.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).primaryText,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(24.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).error,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(24.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).error,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(24.0),
                        ),
                        filled: true,
                        fillColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                        suffixIcon: _searchController.text.isNotEmpty
                            ? InkWell(
                                onTap: () {
                                  _searchController.clear();
                                  setState(() => _currentPage = 0);
                                  _scrollToTop();
                                },
                                child: Icon(
                                  Icons.clear,
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  size: 22,
                                ),
                              )
                            : null,
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.readexPro(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                          ),
                      cursorColor: FlutterFlowTheme.of(context).primaryText,
                    ),
                  ),
                ].divide(const SizedBox(width: 30.0)),
              ),
            ),

            // ── User list ─────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: _buildBody(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Body: routes between loader / error / empty / list
  // ─────────────────────────────────────────────────────────────────────────────

  Widget _buildBody(BuildContext context) {
    // 1. First fetch still in flight → full-screen loader
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 48.0,
              height: 48.0,
              child: CircularProgressIndicator(
                strokeWidth: 3.5,
                valueColor: AlwaysStoppedAnimation<Color>(
                  FlutterFlowTheme.of(context).primary,
                ),
              ),
            ),
            const SizedBox(height: 20.0),
            Text(
              'Fetching users…',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.readexPro(
                      fontWeight: FontWeight.w500,
                    ),
                    fontSize: 15.0,
                    letterSpacing: 0.0,
                  ),
            ),
          ],
        ),
      );
    }

    // 2. Firestore error
    if (_fetchError != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline_rounded,
                size: 48.0, color: FlutterFlowTheme.of(context).error),
            const SizedBox(height: 16.0),
            Text(
              'Could not load users.',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.readexPro(),
                    letterSpacing: 0.0,
                  ),
            ),
          ],
        ),
      );
    }

    // 3. Client-side search filter
    final query = _searchController.text;
    final filteredUsers = _allUsers.where((u) {
      return functions.searchUserfunction(query, u.displayName) == true ||
          functions.searchUserfunction(query, u.email) == true;
    }).toList();

    // 4. Empty state (no users or no search match)
    final int totalUsers = filteredUsers.length;
    if (totalUsers == 0) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.people_outline_rounded,
              size: 56.0,
              color: FlutterFlowTheme.of(context).secondaryText,
            ),
            const SizedBox(height: 16.0),
            Text(
              query.isEmpty ? 'No users found.' : 'No results for "$query".',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.readexPro(),
                    letterSpacing: 0.0,
                  ),
            ),
          ],
        ),
      );
    }

    // 5. Pagination
    const int pageSize = _kPageSize;
    final int totalPages = (totalUsers / pageSize).ceil();
    final int safePage = _currentPage.clamp(0, totalPages - 1);
    final int startIndex = safePage * pageSize;
    final int endIndex = (startIndex + pageSize).clamp(0, totalUsers);
    final List<UserRecord> pageUsers =
        filteredUsers.sublist(startIndex, endIndex);

    // 6. Cards grid + pagination controls
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        // ── Animated cards / skeleton ────────────────────────────────────────
        Expanded(
          child: SingleChildScrollView(
            controller: _scrollController,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _isChangingPage
                  ? _buildSkeletonGrid(
                      context,
                      count: pageUsers.length.clamp(1, _kPageSize),
                      key: const ValueKey('skeleton'),
                    )
                  : Wrap(
                      key: ValueKey('page_$safePage'),
                      spacing: 0.0,
                      runSpacing: 10.0,
                      alignment: WrapAlignment.start,
                      crossAxisAlignment: WrapCrossAlignment.start,
                      direction: Axis.horizontal,
                      runAlignment: WrapAlignment.start,
                      verticalDirection: VerticalDirection.down,
                      clipBehavior: Clip.none,
                      children: List.generate(
                        pageUsers.length,
                        (i) => _buildUserCard(context, pageUsers[i]),
                      ),
                    ),
            ),
          ),
        ),
        const SizedBox(height: 4.0),

        // ── Pagination controls ──────────────────────────────────────────────
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _paginationButton(
                context: context,
                icon: Icons.chevron_left,
                enabled: safePage > 0 && !_isChangingPage,
                onTap: () => _goToPage(-1),
              ),
              const SizedBox(width: 16.0),
              Text(
                '${startIndex + 1}–$endIndex of $totalUsers',
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.readexPro(fontWeight: FontWeight.w600),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(width: 16.0),
              _paginationButton(
                context: context,
                icon: Icons.chevron_right,
                enabled: safePage < totalPages - 1 && !_isChangingPage,
                onTap: () => _goToPage(1),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // User card builder
  // ─────────────────────────────────────────────────────────────────────────────

  Widget _buildUserCard(BuildContext context, UserRecord user) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 10.0, 0.0),
      child: Container(
        width: 500.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          boxShadow: const [
            BoxShadow(
              blurRadius: 4.0,
              color: Color(0x33000000),
              offset: Offset(0.0, 2.0),
            )
          ],
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar + buttons row
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  // ── Avatar ──────────────────────────────────────────────
                  Align(
                    alignment: const AlignmentDirectional(0.0, 0.0),
                    child: Stack(
                      alignment: const AlignmentDirectional(0.0, 0.0),
                      children: [
                        if (user.displayImage.isNotEmpty)
                          Container(
                            width: 170.0,
                            height: 170.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              shape: BoxShape.circle,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(100.0),
                              child: Image.network(
                                user.displayImage,
                                width: 170.0,
                                height: 200.0,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        if (user.displayImage.isEmpty)
                          Container(
                            width: 150.0,
                            height: 150.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              shape: BoxShape.circle,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(100.0),
                              child: Image.asset(
                                'assets/images/user_(1).png',
                                width: 170.0,
                                height: 170.0,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  // ── Action buttons ──────────────────────────────────────
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Row 1: profile | potentials
                        Row(
                          children: [
                            Expanded(
                              child: FFButtonWidget(
                                onPressed: () async {
                                  context.pushNamed(
                                    PotentitalprofileWidget.routeName,
                                    queryParameters: {
                                      'userselect': serializeParam(
                                        user.reference,
                                        ParamType.DocumentReference,
                                      ),
                                    }.withoutNulls,
                                  );
                                },
                                text: 'profile',
                                options: _buttonOptions(context),
                              ),
                            ),
                            Expanded(
                              child: FFButtonWidget(
                                onPressed: () async {
                                  context.pushNamed(
                                    PotentialconnectiondetailsWidget.routeName,
                                    queryParameters: {
                                      'todayuserlist': serializeParam(
                                        user.todayUserList,
                                        ParamType.DocumentReference,
                                        isList: true,
                                      ),
                                    }.withoutNulls,
                                  );
                                },
                                text: 'potentials',
                                options: _buttonOptions(context),
                              ),
                            ),
                          ].divide(const SizedBox(width: 10.0)),
                        ),

                        // Row 2: we met | block list
                        Row(
                          children: [
                            Expanded(
                              child: Builder(
                                builder: (context) => FFButtonWidget(
                                  onPressed: () async {
                                    _chats = await queryChatRecordOnce(
                                      queryBuilder: (chatRecord) =>
                                          chatRecord.where(Filter.or(
                                        Filter('userA',
                                            isEqualTo: user.reference),
                                        Filter('userB',
                                            isEqualTo: user.reference),
                                      )),
                                    );
                                    if (!context.mounted) return;
                                    await showDialog(
                                      context: context,
                                      builder: (dialogContext) => Dialog(
                                        elevation: 0,
                                        insetPadding: EdgeInsets.zero,
                                        backgroundColor: Colors.transparent,
                                        alignment:
                                            const AlignmentDirectional(0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                        child: GestureDetector(
                                          onTap: () {
                                            FocusScope.of(dialogContext)
                                                .unfocus();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                          child: WemetdialogWidget(
                                            userdocument: _chats!,
                                            user: user,
                                            userList: functions
                                                .weMetList(_chats!.toList())
                                                .where(
                                                    (e) => e != user.reference)
                                                .toList()
                                                .unique((e) => e),
                                          ),
                                        ),
                                      ),
                                    );
                                    if (mounted) setState(() {});
                                  },
                                  text: 'we met',
                                  options: _buttonOptions(context),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Builder(
                                builder: (context) => FFButtonWidget(
                                  onPressed: () async {
                                    _reports = await queryReportRecordOnce(
                                      queryBuilder: (r) => r.where(
                                        'user_reference',
                                        isEqualTo: user.reference,
                                      ),
                                    );

                                    _index = 0;
                                    _userList = [];

                                    while (_reports!
                                            .where((e) =>
                                                (e.reportUser != null) ||
                                                (e.chatRef != null))
                                            .toList()
                                            .length >
                                        _index) {
                                      final filtered = _reports!
                                          .where((e) =>
                                              (e.reportUser != null) ||
                                              (e.chatRef != null))
                                          .toList();
                                      final entry =
                                          filtered.elementAtOrNull(_index);
                                      if (entry?.chatRef != null) {
                                        _chat =
                                            await ChatRecord.getDocumentOnce(
                                                entry!.chatRef!);
                                        if (_chat != null) {
                                          _addToUserList(
                                            user.reference == _chat?.userA
                                                ? _chat!.userB!
                                                : _chat!.userA!,
                                          );
                                          if (mounted) setState(() {});
                                        }
                                      } else {
                                        _addToUserList(entry!.reportUser!);
                                        if (mounted) setState(() {});
                                      }
                                      _index++;
                                      if (mounted) setState(() {});
                                    }

                                    _reportsUser = await queryReportRecordOnce(
                                      queryBuilder: (r) => r.where(
                                        'report_user',
                                        isEqualTo: user.reference,
                                      ),
                                    );
                                    while (_reportsUser!.length > _index) {
                                      _addToUserList(_reportsUser!
                                          .elementAtOrNull(_index)!
                                          .userReference!);
                                      if (mounted) setState(() {});
                                      _index++;
                                      if (mounted) setState(() {});
                                    }

                                    if (!context.mounted) return;
                                    await showDialog(
                                      context: context,
                                      builder: (dialogContext) => Dialog(
                                        elevation: 0,
                                        insetPadding: EdgeInsets.zero,
                                        backgroundColor: Colors.transparent,
                                        alignment:
                                            const AlignmentDirectional(0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                        child: GestureDetector(
                                          onTap: () {
                                            FocusScope.of(dialogContext)
                                                .unfocus();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                          child: ShowblockusercomponentWidget(
                                            blockuserlist: functions
                                                .mergeBlockdUserList(
                                                    user.blockedUsers.toList(),
                                                    user.blockUserList.toList())
                                                .where((e) =>
                                                    !_userList.contains(e))
                                                .toList()
                                                .unique((e) => e),
                                          ),
                                        ),
                                      ),
                                    );
                                    _index = 0;
                                    if (mounted) setState(() {});
                                  },
                                  text: 'block list',
                                  options: _buttonOptions(context),
                                ),
                              ),
                            ),
                          ].divide(const SizedBox(width: 10.0)),
                        ),

                        // Row 3: report list | disconnected list
                        Row(
                          children: [
                            Expanded(
                              child: Builder(
                                builder: (context) => FFButtonWidget(
                                  onPressed: () async {
                                    _report = await queryReportRecordOnce(
                                      queryBuilder: (r) => r.where(
                                        'user_reference',
                                        isEqualTo: user.reference,
                                      ),
                                    );
                                    _usersReported =
                                        await queryReportRecordOnce(
                                      queryBuilder: (r) => r.where(
                                        'report_user',
                                        isEqualTo: user.reference,
                                      ),
                                    );
                                    if (!context.mounted) return;
                                    await showDialog(
                                      context: context,
                                      builder: (dialogContext) => Dialog(
                                        elevation: 0,
                                        insetPadding: EdgeInsets.zero,
                                        backgroundColor: Colors.transparent,
                                        alignment:
                                            const AlignmentDirectional(0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                        child: GestureDetector(
                                          onTap: () {
                                            FocusScope.of(dialogContext)
                                                .unfocus();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                          child: ShowreportcomponentWidget(
                                            reports:
                                                functions.mergeReportUserList(
                                              _report!
                                                  .where((e) =>
                                                      (e.chatRef != null) ||
                                                      (e.reportUser != null))
                                                  .toList(),
                                              _usersReported!
                                                  .where((e) =>
                                                      (e.chatRef != null) ||
                                                      (e.userReference != null))
                                                  .toList(),
                                            ),
                                            selectedUserRef: user.reference,
                                          ),
                                        ),
                                      ),
                                    );
                                    if (mounted) setState(() {});
                                  },
                                  text: 'report list',
                                  options: FFButtonOptions(
                                    width: 140.0,
                                    height: 45.0,
                                    padding: const EdgeInsets.all(8.0),
                                    iconPadding:
                                        const EdgeInsetsDirectional.fromSTEB(
                                            0, 0, 0, 0),
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.readexPro(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                          ),
                                          letterSpacing: 0.0,
                                        ),
                                    elevation: 0.0,
                                    borderSide: BorderSide(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      width: 1.5,
                                    ),
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Builder(
                                builder: (context) => FFButtonWidget(
                                  onPressed: () async {
                                    await showDialog(
                                      context: context,
                                      builder: (dialogContext) => Dialog(
                                        elevation: 0,
                                        insetPadding: EdgeInsets.zero,
                                        backgroundColor: Colors.transparent,
                                        alignment:
                                            const AlignmentDirectional(0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                        child: GestureDetector(
                                          onTap: () {
                                            FocusScope.of(dialogContext)
                                                .unfocus();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                          child:
                                              ShowdisconnectedusercomponentWidget(
                                            disconnecteduserlist: user
                                                .disconnectedUsers
                                                .unique((e) => e),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                  text: 'Disconnected list',
                                  options: _buttonOptions(context),
                                ),
                              ),
                            ),
                          ].divide(const SizedBox(width: 10.0)),
                        ),

                        // Row 4: ready to meet
                        Row(
                          children: [
                            Expanded(
                              child: Builder(
                                builder: (context) => FFButtonWidget(
                                  onPressed: () async {
                                    _readyChat = await queryChatRecordOnce(
                                      queryBuilder: (chatRecord) =>
                                          chatRecord.where(Filter.or(
                                        Filter('userA',
                                            isEqualTo: user.reference),
                                        Filter('userB',
                                            isEqualTo: user.reference),
                                      )),
                                    );
                                    if (!context.mounted) return;
                                    await showDialog(
                                      context: context,
                                      builder: (dialogContext) => Dialog(
                                        elevation: 0,
                                        insetPadding: EdgeInsets.zero,
                                        backgroundColor: Colors.transparent,
                                        alignment:
                                            const AlignmentDirectional(0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                        child: GestureDetector(
                                          onTap: () {
                                            FocusScope.of(dialogContext)
                                                .unfocus();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                          child: ShowreadytomeetcomponentWidget(
                                            response: functions
                                                .checkUserResponseForReadytoMeet(
                                              _readyChat!.toList(),
                                              user.reference,
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                    if (mounted) setState(() {});
                                  },
                                  text: 'ready to meet',
                                  options: FFButtonOptions(
                                    width: 140.0,
                                    height: 45.0,
                                    padding: const EdgeInsets.all(8.0),
                                    iconPadding:
                                        const EdgeInsetsDirectional.fromSTEB(
                                            0, 0, 0, 0),
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.readexPro(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                          ),
                                          letterSpacing: 0.0,
                                        ),
                                    elevation: 0.0,
                                    borderSide: BorderSide(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      width: 1.5,
                                    ),
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  'Superuser',
                                  style:
                                      FlutterFlowTheme.of(context).bodyMedium,
                                ),
                                Switch.adaptive(
                                  value: user.superUser,
                                  activeColor:
                                      FlutterFlowTheme.of(context).primary,
                                  onChanged: _updatingSuperUsers
                                          .contains(user.reference.path)
                                      ? null
                                      : (value) => _setSuperUser(user, value),
                                ),
                              ],
                            ),
                          ].divide(const SizedBox(width: 10.0)),
                        ),
                      ].divide(const SizedBox(height: 10.0)),
                    ),
                  ),
                ].divide(const SizedBox(width: 10.0)),
              ),

              // ── Display name ─────────────────────────────────────────────
              Padding(
                padding:
                    const EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 10.0),
                child: Text(
                  valueOrDefault<String>(user.displayName, '[name]'),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font:
                            GoogleFonts.readexPro(fontWeight: FontWeight.w600),
                        fontSize: 18.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),

              // ── Email ────────────────────────────────────────────────────
              Text(
                user.email,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font:
                          GoogleFonts.readexPro(fontWeight: FontWeight.normal),
                      fontSize: 18.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.normal,
                    ),
              ),

              // ── Superuser status ─────────────────────────────────────────

              if (user.superUser)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 5.0,
                  ),
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primary,
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  child: Text(
                    'superuser',
                    style: FlutterFlowTheme.of(context).labelSmall.override(
                          color: FlutterFlowTheme.of(context).primaryBackground,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.0,
                        ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Shared helpers
  // ─────────────────────────────────────────────────────────────────────────────

  FFButtonOptions _buttonOptions(BuildContext context) {
    return FFButtonOptions(
      height: 45.0,
      padding: const EdgeInsets.all(8.0),
      iconPadding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
      color: FlutterFlowTheme.of(context).secondaryBackground,
      textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
            font: GoogleFonts.readexPro(
              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
            ),
            letterSpacing: 0.0,
          ),
      elevation: 0.0,
      borderSide: BorderSide(
        color: FlutterFlowTheme.of(context).primary,
        width: 1.5,
      ),
      borderRadius: BorderRadius.circular(24.0),
    );
  }

  Widget _paginationButton({
    required BuildContext context,
    required IconData icon,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(24.0),
      onTap: enabled ? onTap : null,
      child: Container(
        width: 40.0,
        height: 40.0,
        decoration: BoxDecoration(
          color: enabled
              ? FlutterFlowTheme.of(context).primary
              : FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(24.0),
          border: Border.all(
            color: FlutterFlowTheme.of(context).primary,
            width: 1.5,
          ),
        ),
        child: Icon(
          icon,
          color: enabled
              ? FlutterFlowTheme.of(context).primaryBackground
              : FlutterFlowTheme.of(context).secondaryText,
          size: 20.0,
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Shimmer skeleton helpers (used during page-change transitions only)
  // ─────────────────────────────────────────────────────────────────────────────

  Widget _buildSkeletonGrid(
    BuildContext context, {
    required int count,
    Key? key,
  }) {
    return AnimatedBuilder(
      key: key,
      animation: _shimmerController,
      builder: (context, _) {
        final double shimmerPos = _shimmerController.value;
        final Color base = FlutterFlowTheme.of(context).secondaryBackground;
        final Color highlight = FlutterFlowTheme.of(context)
            .primaryBackground
            .withValues(alpha: 0.75);

        final gradient = LinearGradient(
          begin: Alignment(-1.5 + shimmerPos * 3, 0),
          end: Alignment(-0.5 + shimmerPos * 3, 0),
          colors: [base, highlight, base],
          stops: const [0.0, 0.5, 1.0],
        );

        return Wrap(
          spacing: 0.0,
          runSpacing: 10.0,
          alignment: WrapAlignment.start,
          children: List.generate(count, (_) => _buildSkeletonCard(gradient)),
        );
      },
    );
  }

  Widget _buildSkeletonCard(LinearGradient gradient) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 10.0, 0.0),
      child: Container(
        width: 500.0,
        decoration: BoxDecoration(
          gradient: gradient,
          boxShadow: const [
            BoxShadow(
              blurRadius: 4.0,
              color: Color(0x1A000000),
              offset: Offset(0.0, 2.0),
            )
          ],
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 150.0,
                    height: 150.0,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: Column(
                      children: List.generate(4, (_) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10.0),
                          child: Row(
                            children: [
                              Expanded(
                                  child:
                                      _shimmerBox(height: 45.0, radius: 24.0)),
                              const SizedBox(width: 10.0),
                              Expanded(
                                  child:
                                      _shimmerBox(height: 45.0, radius: 24.0)),
                            ],
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14.0),
              _shimmerBox(height: 18.0, width: 180.0, radius: 6.0),
              const SizedBox(height: 8.0),
              _shimmerBox(height: 16.0, width: 240.0, radius: 6.0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _shimmerBox({
    required double height,
    double? width,
    double radius = 8.0,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

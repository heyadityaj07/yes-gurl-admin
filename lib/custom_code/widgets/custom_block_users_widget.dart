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

import '/index.dart';

import 'package:google_fonts/google_fonts.dart';

/// How many user documents to read from Firestore per request.
const int _kFetchSize = 40;

/// How many new block pairs to reveal before waiting for the next scroll.
const int _kPageSize = 12;

class _BlockPair {
  const _BlockPair({
    required this.user,
    required this.otherRef,
  });

  final UserRecord user;
  final DocumentReference otherRef;
}

class CustomBlockUsersWidget extends StatefulWidget {
  const CustomBlockUsersWidget({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<CustomBlockUsersWidget> createState() => _CustomBlockUsersWidgetState();
}

class _CustomBlockUsersWidgetState extends State<CustomBlockUsersWidget> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final List<_BlockPair> _pairs = [];
  final Set<String> _seenPairs = {};
  final Map<String, UserRecord> _userCache = {};

  Timer? _searchDebounce;
  DocumentSnapshot? _lastDoc;
  bool _hasMore = true;
  bool _isLoading = true;
  bool _isLoadingMore = false;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _loadMore();
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  String get _query => _searchController.text.trim().toLowerCase();

  bool _matchesUser(UserRecord? user) {
    if (_query.isEmpty) return true;
    if (user == null) return false;
    return user.displayName.toLowerCase().contains(_query) ||
        user.email.toLowerCase().contains(_query);
  }

  List<_BlockPair> get _visiblePairs {
    if (_query.isEmpty) return _pairs;
    return _pairs.where((pair) {
      final other = _userCache[pair.otherRef.path];
      return _matchesUser(pair.user) || _matchesUser(other);
    }).toList();
  }

  void _onSearchChanged(String _) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      setState(() {});
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(0);
      }
      _fillForSearch();
    });
    setState(() {});
  }

  /// Keeps paging while a search has fewer matches than one screen.
  Future<void> _fillForSearch() async {
    final query = _query;
    if (query.isEmpty) return;
    var guard = 0;
    while (mounted &&
        _query == query &&
        _hasMore &&
        _visiblePairs.length < _kPageSize &&
        guard < 40) {
      guard++;
      if (_isLoadingMore) {
        await Future.delayed(const Duration(milliseconds: 50));
        continue;
      }
      await _loadMore();
    }
  }

  void _onScroll() {
    if (!_scrollController.hasClients || _isLoadingMore || !_hasMore) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 280) {
      _loadMore();
    }
  }

  String _pairKey(String a, String b) {
    return a.compareTo(b) <= 0 ? '$a|$b' : '$b|$a';
  }

  Future<void> _hydrate(Iterable<DocumentReference> refs) async {
    final missing =
        refs.where((ref) => !_userCache.containsKey(ref.path)).toList();
    for (var i = 0; i < missing.length; i += 10) {
      final chunk = missing.skip(i).take(10);
      final docs = await Future.wait(chunk.map((ref) => ref.get()));
      for (final doc in docs) {
        if (!doc.exists) continue;
        _userCache[doc.reference.path] = UserRecord.fromSnapshot(doc);
      }
    }
  }

  /// Reads the next slice of users and keeps only new block pairs.
  /// Both sides of a block share one card, so A→B and B→A are not listed twice.
  Future<void> _loadMore() async {
    if (_isLoadingMore || !_hasMore) return;
    _isLoadingMore = true;
    if (mounted) setState(() {});

    try {
      var added = 0;
      while (_hasMore && added < _kPageSize) {
        Query query = UserRecord.collection
            .orderBy(FieldPath.documentId)
            .limit(_kFetchSize);
        final cursor = _lastDoc;
        if (cursor != null) {
          query = query.startAfterDocument(cursor);
        }

        final snap = await query.get();
        if (snap.docs.isEmpty) {
          _hasMore = false;
          break;
        }

        _lastDoc = snap.docs.last;
        if (snap.docs.length < _kFetchSize) {
          _hasMore = false;
        }

        final newPairs = <_BlockPair>[];
        for (final doc in snap.docs) {
          final user = UserRecord.fromSnapshot(doc);
          _userCache[user.reference.path] = user;
          if (user.blockedUsers.isEmpty) continue;

          for (final other in user.blockedUsers) {
            if (other.path == user.reference.path) continue;
            if (!_seenPairs.add(_pairKey(user.reference.path, other.path))) {
              continue;
            }
            newPairs.add(_BlockPair(user: user, otherRef: other));
            added++;
          }
        }

        if (newPairs.isNotEmpty) {
          await _hydrate(newPairs.map((pair) => pair.otherRef));
          _pairs.addAll(newPairs);
          if (mounted) setState(() {});
        }
      }
      _error = null;
    } catch (err) {
      _error = err;
    } finally {
      _isLoading = false;
      _isLoadingMore = false;
      if (mounted) {
        setState(() {});
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || !_scrollController.hasClients || !_hasMore) return;
          if (_scrollController.position.maxScrollExtent <= 0) {
            _loadMore();
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          Expanded(child: _buildBody(context)),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(10.0, 10.0, 15.0, 8.0),
      child: Row(
        children: [
          Text(
            'Blocks',
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.readexPro(
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  fontSize: 20.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
          ),
          const SizedBox(width: 16.0),
          SizedBox(
            width: 400.0,
            child: TextFormField(
              controller: _searchController,
              focusNode: _searchFocusNode,
              onChanged: _onSearchChanged,
              autofocus: false,
              decoration: InputDecoration(
                isDense: false,
                hintText: 'Search user',
                hintStyle: FlutterFlowTheme.of(context).labelMedium.override(
                      font: GoogleFonts.readexPro(
                        fontWeight:
                            FlutterFlowTheme.of(context).labelMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelMedium.fontStyle,
                      ),
                      letterSpacing: 0.0,
                    ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).primaryText,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).primaryText,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                filled: true,
                fillColor: FlutterFlowTheme.of(context).secondaryBackground,
                suffixIcon: _searchController.text.isNotEmpty
                    ? InkWell(
                        onTap: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                        child: Icon(
                          Icons.clear,
                          color: FlutterFlowTheme.of(context).primaryText,
                          size: 22.0,
                        ),
                      )
                    : null,
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.readexPro(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    letterSpacing: 0.0,
                  ),
              cursorColor: FlutterFlowTheme.of(context).primaryText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_isLoading && _pairs.isEmpty) {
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
            // const SizedBox(height: 20.0),
            // Text(
            //   'Loading blocks…',
            //   style: FlutterFlowTheme.of(context).bodyMedium.override(
            //         font: GoogleFonts.readexPro(fontWeight: FontWeight.w500),
            //         fontSize: 15.0,
            //         letterSpacing: 0.0,
            //       ),
            // ),
          ],
        ),
      );
    }

    if (_error != null && _pairs.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 48.0,
              color: FlutterFlowTheme.of(context).error,
            ),
            const SizedBox(height: 16.0),
            Text(
              'Could not load blocked users.',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.readexPro(),
                    letterSpacing: 0.0,
                  ),
            ),
            const SizedBox(height: 16.0),
            TextButton(
              onPressed: () {
                _error = null;
                _hasMore = true;
                _loadMore();
              },
              child: const Text('Try again'),
            ),
          ],
        ),
      );
    }

    final visible = _visiblePairs;
    if (visible.isEmpty) {
      return Center(
        child: _isLoadingMore
            ? SizedBox(
                width: 28.0,
                height: 28.0,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.people_outline_rounded,
                    size: 56.0,
                    color: FlutterFlowTheme.of(context).secondaryText,
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    _query.isEmpty
                        ? 'No blocked users found.'
                        : 'No blocks for "$_query".',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.readexPro(),
                          letterSpacing: 0.0,
                        ),
                  ),
                ],
              ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: SingleChildScrollView(
        primary: true,
        child: Wrap(
            spacing: 15.0,
            runSpacing: 15.0,
            alignment: WrapAlignment.start,
            crossAxisAlignment: WrapCrossAlignment.start,
            direction: Axis.horizontal,
            runAlignment: WrapAlignment.start,
            verticalDirection: VerticalDirection.down,
            clipBehavior: Clip.none,
            children: List.generate(visible.length + 1, (wrapIndex) {
              if (wrapIndex == visible.length) {
                return _buildFooter(context);
              }
              return _buildPairCard(context, visible[wrapIndex]);
            })),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    if (_isLoadingMore) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Center(
          child: SizedBox(
            width: 28.0,
            height: 28.0,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(
                FlutterFlowTheme.of(context).primary,
              ),
            ),
          ),
        ),
      );
    }
    if (!_hasMore) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Center(
          child: Text(
            '${_visiblePairs.length} block${_visiblePairs.length == 1 ? '' : 's'}',
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.readexPro(),
                  color: FlutterFlowTheme.of(context).secondaryText,
                  letterSpacing: 0.0,
                ),
          ),
        ),
      );
    }
    return const SizedBox(height: 24.0);
  }

  Widget _buildPairCard(BuildContext context, _BlockPair pair) {
    final other = _userCache[pair.otherRef.path];
    return Container(
      width: 400.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        boxShadow: const [
          BoxShadow(
            blurRadius: 4.0,
            color: Color(0x33000000),
            offset: Offset(0.0, 2.0),
          ),
        ],
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _userRow(context, pair.user, avatarSize: 60.0),
            Padding(
              padding:
                  const EdgeInsetsDirectional.fromSTEB(20.0, 12.0, 0.0, 8.0),
              child: Text(
                'Blocked with',
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.readexPro(fontWeight: FontWeight.w500),
                      fontSize: 16.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
            if (other != null)
              _userRow(context, other, avatarSize: 50.0)
            else
              _missingUserRow(context),
          ],
        ),
      ),
    );
  }

  Widget _userRow(
    BuildContext context,
    UserRecord user, {
    required double avatarSize,
  }) {
    return InkWell(
      splashColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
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
      child: Row(
        children: [
          _avatar(context, user.displayImage, avatarSize),
          const SizedBox(width: 10.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  valueOrDefault<String>(user.displayName, 'Name'),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font:
                            GoogleFonts.readexPro(fontWeight: FontWeight.w500),
                        fontSize: 18.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                Text(
                  valueOrDefault<String>(user.email, '.'),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font:
                            GoogleFonts.readexPro(fontWeight: FontWeight.w500),
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _missingUserRow(BuildContext context) {
    return Row(
      children: [
        _avatar(context, '', 50.0),
        const SizedBox(width: 10.0),
        Expanded(
          child: Text(
            'User unavailable',
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.readexPro(fontWeight: FontWeight.w500),
                  fontSize: 16.0,
                  letterSpacing: 0.0,
                  color: FlutterFlowTheme.of(context).secondaryText,
                ),
          ),
        ),
      ],
    );
  }

  Widget _avatar(BuildContext context, String imageUrl, double size) {
    final hasImage = imageUrl.isNotEmpty;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        shape: BoxShape.circle,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100.0),
        child: hasImage
            ? Image.network(
                imageUrl,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Image.asset(
                  'assets/images/user_(1).png',
                  width: size,
                  height: size,
                  fit: BoxFit.contain,
                ),
              )
            : Image.asset(
                'assets/images/user_(1).png',
                width: size,
                height: size,
                fit: BoxFit.contain,
              ),
      ),
    );
  }
}

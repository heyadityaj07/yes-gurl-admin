import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

bool? timeComparison(
  DateTime time1,
  DateTime timeb,
) {
  if (timeb.isBefore(time1)) {
    return false;
  } else {
    return true;
  }
}

DateTime? nextDay(DateTime currentDay) {
  return DateTime(currentDay.year, currentDay.month, currentDay.day + 1, 0, 0);
}

bool searchUserfunction(
  String? searchQuery,
  String? userName,
) {
  return userName?.toLowerCase().contains(searchQuery?.toLowerCase() ?? "") ??
      false;
}

int? countaverage(
  List<EventsRecord>? eventdocument,
  List<EventsCommentRecord>? eventcommentdocument,
) {
  int value = 0;

  for (final comment in eventcommentdocument ?? []) {
    final exists = eventcommentdocument?.any(
          (event) => event.reference == comment.reference,
        ) ??
        false;

    if (exists) {
      value += 1;
    }
  }

  return (value / (eventdocument?.length ?? 0)).toInt();
}

int? countaverageCopy(List<EventsRecord>? eventdocument) {
  int value = 0;

  for (EventsRecord comment in eventdocument ?? []) {
    value += comment.getTicketList.length;
  }

  return (value / (eventdocument?.length ?? 0)).toInt();
}

int? getRecommendation(
  String userPersonalityType,
  String currentUserPersonalityType,
) {
  Map<String, Map<String, List<String>>> personalityCompatibility = {
    'intj': {
      'compatible': ['entp', 'entj', 'enfp'],
      'potential': ['intp', 'enfj', 'infj', 'infp', 'estp'],
      'try your luck': [
        'intj',
        'isfp',
        'isfj',
        'esfp',
        'esfj',
        'istp',
        'istj',
        'estj'
      ],
    },
    'intp': {
      'compatible': ['entj', 'entp', 'enfj'],
      'potential': ['intj', 'intp', 'enfp', 'infj', 'infp', 'estj'],
      'try your luck': ['isfp', 'isfj', 'esfp', 'esfj', 'istp', 'istj', 'estp'],
    },
    'entj': {
      'compatible': ['intp', 'intj', 'infp'],
      'potential': ['entp', 'enfj', 'enfp', 'infj', 'isfj', 'istp'],
      'try your luck': ['entj', 'isfp', 'esfp', 'esfj', 'istj', 'estp', 'estj'],
    },
    'entp': {
      'compatible': ['intj', 'intp', 'infj'],
      'potential': ['entj', 'enfj', 'enfp', 'infp', 'istj'],
      'try your luck': [
        'entp',
        'isfp',
        'isfj',
        'esfp',
        'esfj',
        'istp',
        'estp',
        'estj'
      ],
    },
    'infj': {
      'compatible': ['enfp', 'enfj', 'entp'],
      'potential': [
        'entj',
        'intj',
        'intp',
        'infj',
        'infp',
        'esfj',
        'esfp',
        'isfp',
        'estj',
        'estp'
      ],
      'try your luck': ['isfj', 'istp', 'istj'],
    },
    'infp': {
      'compatible': ['enfj', 'enfp', 'entj'],
      'potential': [
        'entp',
        'intj',
        'intp',
        'infj',
        'infp',
        'esfj',
        'isfp',
        'estj'
      ],
      'try your luck': ['isfj', 'esfp', 'istp', 'istj', 'estp'],
    },
    'enfj': {
      'compatible': ['infp', 'infj', 'intp'],
      'potential': [
        'entj',
        'entp',
        'intj',
        'enfj',
        'enfp',
        'esfj',
        'esfp',
        'isfj',
        'isfp'
      ],
      'try your luck': ['istp', 'istj', 'estp', 'estj'],
    },
    'enfp': {
      'compatible': ['infj', 'infp', 'intj'],
      'potential': [
        'entj',
        'entp',
        'intp',
        'enfj',
        'enfp',
        'esfj',
        'esfp',
        'isfj',
        'istj'
      ],
      'try your luck': ['isfp', 'istp', 'estp', 'estj'],
    },
    'istj': {
      'compatible': ['estp', 'estj', 'esfp'],
      'potential': ['entp', 'enfp', 'esfj', 'isfj', 'isfp', 'istp'],
      'try your luck': ['infp', 'infj', 'enfj', 'intp', 'intj', 'entj', 'istj'],
    },
    'isfj': {
      'compatible': ['esfp', 'esfj', 'estp'],
      'potential': ['entj', 'enfj', 'enfp', 'isfp', 'estj', 'istj', 'istp'],
      'try your luck': ['infp', 'infj', 'intp', 'intj', 'entp', 'isfj'],
    },
    'estj': {
      'compatible': ['istp', 'istj', 'isfp'],
      'potential': ['intp', 'infj', 'infp', 'esfj', 'esfp', 'isfj', 'estp'],
      'try your luck': ['enfp', 'enfj', 'intj', 'entp', 'entj', 'estj'],
    },
    'esfj': {
      'compatible': ['isfp', 'isfj', 'istp'],
      'potential': [
        'enfj',
        'enfp',
        'infj',
        'infp',
        'esfp',
        'estj',
        'estp',
        'istj'
      ],
      'try your luck': ['intp', 'intj', 'entp', 'entj', 'esfj'],
    },
    'istp': {
      'compatible': ['estj', 'estp', 'esfj'],
      'potential': ['entj', 'esfp', 'isfj', 'isfp', 'istj'],
      'try your luck': [
        'infp',
        'infj',
        'enfp',
        'enfj',
        'intp',
        'intj',
        'entp',
        'istp'
      ],
    },
    'isfp': {
      'compatible': ['esfj', 'esfp', 'estj'],
      'potential': ['enfj', 'infj', 'infp', 'isfj', 'estp', 'istj', 'istp'],
      'try your luck': ['enfp', 'intp', 'intj', 'entp', 'entj', 'isfp'],
    },
    'estp': {
      'compatible': ['istj', 'istp', 'isfj'],
      'potential': ['intj', 'infj', 'esfj', 'esfp', 'isfp', 'estj'],
      'try your luck': ['infp', 'enfp', 'enfj', 'intp', 'entp', 'entj', 'estp'],
    },
    'esfp': {
      'compatible': ['isfj', 'isfp', 'istj'],
      'potential': ['enfj', 'enfp', 'infj', 'esfj', 'estj', 'estp', 'istp'],
      'try your luck': ['infp', 'intp', 'intj', 'entp', 'entj', 'esfp'],
    },
  };
  for (var type in personalityCompatibility.keys) {
    if (currentUserPersonalityType.contains(type)) {
      var category = personalityCompatibility[type];

      // Check if userPersonalityType contains any compatible personality type
      if (category!['compatible']!.contains(userPersonalityType)) {
        return 0; // Compatible
      }
      // Check if userPersonalityType contains any potential personality type
      else if (category['potential']!.contains(userPersonalityType)) {
        return 1; // Potential
      }
      // Check if userPersonalityType contains any "try your luck" personality type
      else if (category['try your luck']!.contains(userPersonalityType)) {
        return 2; // Try your luck
      }
    }
  }

  return -1; // If no match found
}

int calculateAge(DateTime birthDate) {
  int age = 0;

  final currentDate = DateTime.now();
  age = currentDate.year - birthDate.year;
  if (currentDate.month < birthDate.month ||
      (currentDate.month == birthDate.month &&
          currentDate.day < birthDate.day)) {
    age--;
  }
  return age;
}

String generateDateFormateForLinkup(DateTime date) {
  String weekday = DateFormat('E').format(date);

  // Day with suffix
  int day = date.day;
  String suffix;

  if (day >= 11 && day <= 13) {
    suffix = "th";
  } else {
    switch (day % 10) {
      case 1:
        suffix = "st";
        break;
      case 2:
        suffix = "nd";
        break;
      case 3:
        suffix = "rd";
        break;
      default:
        suffix = "th";
    }
  }

  // Month name
  String month = DateFormat('MMMM').format(date);

  // Final formatted string
  return "$weekday, $day$suffix $month";
}

List<DocumentReference> weMetList(List<ChatRecord> chat) {
  return chat
      .expand((c) => c.weMetList ?? <DocumentReference>[])
      .toSet()
      .toList();
}

List<DocumentReference> mergeBlockdUserList(
  List<DocumentReference> block1,
  List<DocumentReference> block2,
) {
  return {
    ...block1,
    ...block2,
  }.toList();
}

List<ReportRecord> mergeReportUserList(
  List<ReportRecord> report1,
  List<ReportRecord> report2,
) {
  return {
    ...report1,
    ...report2,
  }.toList();
}

List<SelectUserResponseStruct> checkUserResponseForReadytoMeet(
  List<ChatRecord> chat,
  DocumentReference currentUser,
) {
  final List<SelectUserResponseStruct> adminVisibleList = [];
  final Set<DocumentReference> addedUsers = {};
  for (final c in chat) {
    DocumentReference? otherUser;

    if (c.userA == currentUser) {
      otherUser = c.userB;
    } else if (c.userB == currentUser) {
      otherUser = c.userA;
    } else {
      continue;
    }
    if (addedUsers.contains(otherUser)) continue;

    final currentUserResponses =
        c.responseList.where((e) => e.userReference == currentUser).toList();

    if (currentUserResponses.isEmpty) continue;

    currentUserResponses.sort(
      (a, b) => (b.responseCreatedTime ?? DateTime(0))
          .compareTo(a.responseCreatedTime ?? DateTime(0)),
    );

    final latestResponse = currentUserResponses.first;
    if (latestResponse.responseType == 'Already Met') {
      continue;
    }

    if (latestResponse.responseType == 'Ready to meet' ||
        latestResponse.responseType == "Don't want to ever meet") {
      addedUsers.add(otherUser!);

      adminVisibleList.add(
        SelectUserResponseStruct(
          userReference: otherUser,
          responseType: latestResponse.responseType,
          responseCreatedTime: latestResponse.responseCreatedTime,
        ),
      );
    }
  }

  return adminVisibleList;
}

List<dynamic> blockeUserFunction(List<UserRecord> users) {
  return [];
}

double getPollProgress(
  List<VoteDataStruct> voteDetails,
  String option,
) {
  if (voteDetails.isEmpty) {
    return 0.0;
  }

  int totalVotes = voteDetails.length;
  int optionVotes = 0;

  for (final vote in voteDetails) {
    if (vote.selectedOption == option) {
      optionVotes++;
    }
  }

  return totalVotes == 0 ? 0.0 : optionVotes / totalVotes;
}

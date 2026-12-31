import 'package:flutter/material.dart';
import 'package:untitled3/models/curriculum_model.dart';

/// Offline ASL fingerspelling curriculum. J and Z include movement guidance
/// because those letters are produced with motion in ASL.
class CurriculumService {
  static final CurriculumService _instance = CurriculumService._internal();
  factory CurriculumService() => _instance;
  CurriculumService._internal();

  static const _descriptions = <String, String>{
    'A':
        'Close your fingers into a fist and rest your thumb beside the index finger.',
    'B':
        'Hold four fingers straight together with the thumb folded across the palm.',
    'C': 'Curve your fingers and thumb to make a C-shaped opening.',
    'D':
        'Point the index finger up; touch the other fingertips to the thumb in a circle.',
    'E':
        'Curl all four fingers toward the palm and fold the thumb across them.',
    'F':
        'Touch the index fingertip to the thumb; extend the other three fingers.',
    'G': 'Extend the index finger and thumb parallel, pointing sideways.',
    'H': 'Extend the index and middle fingers together, pointing sideways.',
    'I': 'Close the hand and extend the little finger.',
    'J':
        'Start with the I handshape and trace a J in the air with the little finger.',
    'K':
        'Raise the index and middle fingers in a V; place the thumb between them.',
    'L': 'Extend the thumb and index finger at right angles; curl the others.',
    'M': 'Curl the fingers over the thumb so it rests beneath three fingers.',
    'N': 'Curl the fingers over the thumb so it rests beneath two fingers.',
    'O': 'Curve the fingers and thumb together to form a small O.',
    'P': 'Form the K handshape and angle it downward.',
    'Q':
        'Extend the index finger and thumb sideways, then angle the hand downward.',
    'R':
        'Cross the middle finger over the index finger and curl the remaining fingers.',
    'S':
        'Close the fingers into a fist with the thumb folded across the front.',
    'T':
        'Place the thumb between the index and middle fingers, then close the hand.',
    'U':
        'Extend the index and middle fingers together; curl the other fingers.',
    'V': 'Extend the index and middle fingers apart in a V; curl the others.',
    'W':
        'Extend the index, middle, and ring fingers; fold the thumb and little finger.',
    'X':
        'Raise the index finger and bend it into a hook; curl the other fingers.',
    'Y':
        'Extend the thumb and little finger while the three middle fingers stay curled.',
    'Z': 'Extend the index finger and trace a Z in the air.',
  };

  static const _tips = <String, String>{
    'A': 'Fist closed; thumb rests along the side.',
    'B': 'Four straight fingers together; thumb across the palm.',
    'C': 'Keep a rounded C-shaped gap between fingers and thumb.',
    'D': 'Index up; other fingertips meet the thumb.',
    'E': 'Curl fingertips toward the palm under the thumb.',
    'F': 'Index touches thumb; three fingers remain extended.',
    'G': 'Thumb and index point sideways in parallel.',
    'H': 'Index and middle fingers together, pointing sideways.',
    'I': 'Little finger extended.',
    'J': 'Hold I, then move the little finger along a J path.',
    'K': 'Index and middle up; thumb touches between them.',
    'L': 'Thumb and index make an L corner.',
    'M': 'Thumb tucked under three curled fingers.',
    'N': 'Thumb tucked under two curled fingers.',
    'O': 'Fingertips and thumb form a rounded O.',
    'P': 'K handshape angled down.',
    'Q': 'G handshape angled down.',
    'R': 'Cross the middle finger over the index.',
    'S': 'Fist with thumb across the front.',
    'T': 'Thumb between index and middle fingers.',
    'U': 'Index and middle together and upright.',
    'V': 'Index and middle apart in a V.',
    'W': 'Three fingers extended: index, middle, and ring.',
    'X': 'Index finger bent like a hook.',
    'Y': 'Thumb and little finger extended.',
    'Z': 'Trace a Z with the index finger.',
  };

  static const _glyphs = <String, List<String>>{
    'A': ['0.2,0.8 0.5,0.2 0.8,0.8', '0.34,0.55 0.66,0.55'],
    'B': [
      '0.25,0.2 0.25,0.8',
      '0.25,0.2 0.7,0.2 0.72,0.48 0.25,0.5',
      '0.25,0.5 0.72,0.52 0.7,0.8 0.25,0.8'
    ],
    'C': ['0.72,0.25 0.48,0.18 0.27,0.3 0.2,0.5 0.27,0.7 0.48,0.82 0.72,0.75'],
    'D': [
      '0.25,0.2 0.25,0.8',
      '0.25,0.2 0.58,0.2 0.76,0.35 0.76,0.65 0.58,0.8 0.25,0.8'
    ],
    'E': ['0.72,0.2 0.28,0.2 0.28,0.8 0.72,0.8', '0.28,0.5 0.62,0.5'],
    'F': ['0.28,0.8 0.28,0.2 0.72,0.2', '0.28,0.48 0.62,0.48'],
    'G': [
      '0.74,0.28 0.5,0.18 0.27,0.3 0.2,0.5 0.27,0.7 0.5,0.82 0.75,0.72 0.75,0.55 0.52,0.55'
    ],
    'H': ['0.25,0.2 0.25,0.8', '0.75,0.2 0.75,0.8', '0.25,0.5 0.75,0.5'],
    'I': ['0.28,0.2 0.72,0.2', '0.5,0.2 0.5,0.8', '0.28,0.8 0.72,0.8'],
    'J': ['0.28,0.2 0.72,0.2', '0.5,0.2 0.5,0.68 0.4,0.8 0.28,0.72'],
    'K': ['0.25,0.2 0.25,0.8', '0.72,0.2 0.28,0.52 0.74,0.8'],
    'L': ['0.28,0.2 0.28,0.8 0.74,0.8'],
    'M': ['0.24,0.8 0.24,0.2 0.5,0.53 0.76,0.2 0.76,0.8'],
    'N': ['0.25,0.8 0.25,0.2 0.75,0.8 0.75,0.2'],
    'O': [
      '0.5,0.18 0.72,0.25 0.8,0.5 0.72,0.75 0.5,0.82 0.28,0.75 0.2,0.5 0.28,0.25 0.5,0.18'
    ],
    'P': ['0.28,0.8 0.28,0.2 0.58,0.2 0.75,0.32 0.7,0.48 0.28,0.5'],
    'Q': ['0.25,0.2 0.25,0.8 0.6,0.8 0.76,0.68 0.7,0.52 0.25,0.5'],
    'R': [
      '0.28,0.8 0.28,0.2 0.58,0.2 0.74,0.33 0.7,0.48 0.28,0.5',
      '0.5,0.5 0.75,0.8'
    ],
    'S': [
      '0.72,0.25 0.5,0.18 0.28,0.25 0.28,0.42 0.7,0.58 0.72,0.75 0.5,0.82 0.28,0.75'
    ],
    'T': ['0.24,0.2 0.76,0.2', '0.5,0.2 0.5,0.8'],
    'U': ['0.28,0.2 0.28,0.62 0.38,0.8 0.5,0.8 0.72,0.62 0.72,0.2'],
    'V': ['0.28,0.2 0.5,0.8 0.72,0.2'],
    'W': ['0.2,0.2 0.32,0.8 0.5,0.4 0.68,0.8 0.8,0.2'],
    'X': ['0.28,0.2 0.72,0.2', '0.5,0.2 0.5,0.8', '0.3,0.5 0.7,0.5'],
    'Y': ['0.25,0.2 0.5,0.5 0.75,0.2', '0.5,0.5 0.5,0.8'],
    'Z': ['0.25,0.2 0.75,0.2 0.25,0.8 0.75,0.8'],
  };

  List<Offset> _parseStroke(String stroke) => stroke.split(' ').map((pair) {
        final coordinates = pair.split(',');
        return Offset(
            double.parse(coordinates[0]), double.parse(coordinates[1]));
      }).toList();

  List<ModuleModel> getModules() {
    const alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    const groups = [
      (start: 0, end: 6, title: 'Foundations'),
      (start: 6, end: 13, title: 'Core handshapes'),
      (start: 13, end: 20, title: 'More letters'),
      (start: 20, end: 26, title: 'Finish the alphabet'),
    ];
    return [
      for (var index = 0; index < groups.length; index++)
        ModuleModel(
          id: 'asl_${index + 1}',
          title:
              'Module ${index + 1}: ${groups[index].title} (${alphabet[groups[index].start]}–${alphabet[groups[index].end - 1]})',
          description:
              'Learn and practice the ASL fingerspelling letters ${alphabet.substring(groups[index].start, groups[index].end)}.',
          order: index + 1,
          isUnlocked: true,
          progressPercent: 0,
          letters: [
            for (final letter in alphabet
                .substring(groups[index].start, groups[index].end)
                .split(''))
              LetterModel(
                id: 'asl_${letter.toLowerCase()}',
                char: letter,
                description: _descriptions[letter]!,
                visualTip: _tips[letter]!,
                masteryPercent: 0,
                defaultStrokes: _glyphs[letter]!.map(_parseStroke).toList(),
              ),
          ],
        ),
    ];
  }
}

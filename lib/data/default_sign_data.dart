import 'package:untitled3/models/sign_models.dart';

class DefaultSignData {
  static Map<String, SignModel> getSigns() {
    final Map<String, SignModel> dict = {};

    for (int i = 65; i <= 90; i++) {
      final char = String.fromCharCode(i);
      HandPose p = HandPose.open;
      String desc = 'Form sign for letter $char';

      if (char == 'A') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.1, splay: -0.3),
          index: FingerPose(curl: 0.85),
          middle: FingerPose(curl: 0.85),
          ring: FingerPose(curl: 0.85),
          pinky: FingerPose(curl: 0.85),
        );
        desc = 'Fist with thumb resting along side of index finger.';
      } else if (char == 'B') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.8, splay: -0.2),
          index: FingerPose.extended,
          middle: FingerPose.extended,
          ring: FingerPose.extended,
          pinky: FingerPose.extended,
        );
        desc = 'Open hand with 4 fingers straight up, thumb tucked across palm.';
      } else if (char == 'C') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.4, splay: 0.2),
          index: FingerPose(curl: 0.4),
          middle: FingerPose(curl: 0.4),
          ring: FingerPose(curl: 0.4),
          pinky: FingerPose(curl: 0.4),
          spread: 0.2,
        );
        desc = 'Curved fingers and thumb forming C shape.';
      } else if (char == 'D') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.6),
          index: FingerPose.extended,
          middle: FingerPose(curl: 0.8),
          ring: FingerPose(curl: 0.8),
          pinky: FingerPose(curl: 0.8),
        );
        desc = 'Index finger straight up; thumb touches middle and ring tips.';
      } else if (char == 'E') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.9),
          index: FingerPose(curl: 0.9),
          middle: FingerPose(curl: 0.9),
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'Fingers curled tight touching thumb pressed underneath.';
      } else if (char == 'F') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.5),
          index: FingerPose(curl: 0.5),
          middle: FingerPose.extended,
          ring: FingerPose.extended,
          pinky: FingerPose.extended,
          spread: 0.2,
        );
        desc = 'Index & thumb tips touch forming O; other 3 fingers extended.';
      } else if (char == 'G') {
        p = const HandPose(
          wristRoll: 1.2,
          thumb: FingerPose.extended,
          index: FingerPose.extended,
          middle: FingerPose(curl: 0.9),
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'Index finger and thumb pointing parallel horizontally.';
      } else if (char == 'H') {
        p = const HandPose(
          wristRoll: 1.2,
          thumb: FingerPose(curl: 0.8),
          index: FingerPose.extended,
          middle: FingerPose.extended,
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'Index and middle fingers extended together horizontally.';
      } else if (char == 'I') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.8),
          index: FingerPose(curl: 0.9),
          middle: FingerPose(curl: 0.9),
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose.extended,
        );
        desc = 'Pinky finger straight up; other fingers folded into fist.';
      } else if (char == 'J') {
        p = const HandPose(
          trace: 'j',
          thumb: FingerPose(curl: 0.8),
          index: FingerPose(curl: 0.9),
          middle: FingerPose(curl: 0.9),
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose.extended,
        );
        desc = 'Pinky extends straight up and traces a J curve motion.';
      } else if (char == 'K') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.2, splay: 0.3),
          index: FingerPose.extended,
          middle: FingerPose(curl: 0.3, splay: -0.2),
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'Index extended up, middle finger angled forward, thumb in between.';
      } else if (char == 'L') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.0, splay: -0.8),
          index: FingerPose.extended,
          middle: FingerPose(curl: 0.9),
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'Index finger straight up and thumb out perpendicular forming L.';
      } else if (char == 'M') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.9),
          index: FingerPose(curl: 0.7),
          middle: FingerPose(curl: 0.7),
          ring: FingerPose(curl: 0.7),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'Thumb tucked under index, middle, and ring fingers.';
      } else if (char == 'N') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.9),
          index: FingerPose(curl: 0.7),
          middle: FingerPose(curl: 0.7),
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'Thumb tucked under index and middle fingers.';
      } else if (char == 'O') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.5),
          index: FingerPose(curl: 0.5),
          middle: FingerPose(curl: 0.5),
          ring: FingerPose(curl: 0.5),
          pinky: FingerPose(curl: 0.5),
        );
        desc = 'All fingers and thumb curve touching to form an O shape.';
      } else if (char == 'P') {
        p = const HandPose(
          wristPitch: 0.8,
          thumb: FingerPose(curl: 0.2),
          index: FingerPose.extended,
          middle: FingerPose(curl: 0.4),
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'K-shape hand pointed downward.';
      } else if (char == 'Q') {
        p = const HandPose(
          wristPitch: 0.9,
          thumb: FingerPose.extended,
          index: FingerPose.extended,
          middle: FingerPose(curl: 0.9),
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'G-shape hand pointed downward.';
      } else if (char == 'R') {
        p = const HandPose(
          crossedIndex: true,
          thumb: FingerPose(curl: 0.8),
          index: FingerPose.extended,
          middle: FingerPose.extended,
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'Index and middle fingers crossed.';
      } else if (char == 'S') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.8, splay: 0.1),
          index: FingerPose(curl: 0.95),
          middle: FingerPose(curl: 0.95),
          ring: FingerPose(curl: 0.95),
          pinky: FingerPose(curl: 0.95),
        );
        desc = 'Fist with thumb wrapped across front of fingers.';
      } else if (char == 'T') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.7),
          index: FingerPose(curl: 0.8),
          middle: FingerPose(curl: 0.9),
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'Thumb tucked under index finger only.';
      } else if (char == 'U') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.8),
          index: FingerPose.extended,
          middle: FingerPose.extended,
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'Index and middle fingers extended straight up together.';
      } else if (char == 'V') {
        p = const HandPose(
          spread: 0.3,
          thumb: FingerPose(curl: 0.8),
          index: FingerPose.extended,
          middle: FingerPose.extended,
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'Index and middle fingers extended apart in a V shape.';
      } else if (char == 'W') {
        p = const HandPose(
          spread: 0.25,
          thumb: FingerPose(curl: 0.8),
          index: FingerPose.extended,
          middle: FingerPose.extended,
          ring: FingerPose.extended,
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'Index, middle, and ring fingers extended apart in a W.';
      } else if (char == 'X') {
        p = const HandPose(
          hookedIndex: true,
          thumb: FingerPose(curl: 0.8),
          index: FingerPose(curl: 0.5),
          middle: FingerPose(curl: 0.9),
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'Index finger bent into a hook shape.';
      } else if (char == 'Y') {
        p = const HandPose(
          thumb: FingerPose(curl: 0.0, splay: -0.6),
          index: FingerPose(curl: 0.9),
          middle: FingerPose(curl: 0.9),
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.0, splay: 0.6),
        );
        desc = 'Thumb and pinky extended out, middle fingers folded.';
      } else if (char == 'Z') {
        p = const HandPose(
          trace: 'z',
          thumb: FingerPose(curl: 0.8),
          index: FingerPose.extended,
          middle: FingerPose(curl: 0.9),
          ring: FingerPose(curl: 0.9),
          pinky: FingerPose(curl: 0.9),
        );
        desc = 'Index finger traces a Z pattern in the air.';
      }

      dict[char] = SignModel(
        id: 'sign_$char',
        letter: char,
        type: 'letter',
        title: 'Letter $char',
        description: desc,
        pose: p,
      );
    }

    return dict;
  }
}

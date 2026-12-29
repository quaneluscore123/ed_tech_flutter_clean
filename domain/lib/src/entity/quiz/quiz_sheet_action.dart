sealed class QuizSheetAction {
  const QuizSheetAction();
}

class QuizSheetQuestionSelected extends QuizSheetAction {
  const QuizSheetQuestionSelected(this.index);

  final int index;
}

class QuizSheetSubmitted extends QuizSheetAction {
  const QuizSheetSubmitted();
}

```mermaid
graph TD
    AuthenticatedUser[Authenticated User] --> choosePractice[Choose Practice at home page]
    choosePractice --> practiceConf[Practice Configuration] 
    practiceConf -- Configure question number, level, question's category according to user's selected exam --> practice[Start Practice Session]
    practice --> answerQuestion[Answer Question]
    answerQuestion --> nextQuestion[Next Question]
    answerQuestion --> submitAnswer[Submit Answer]
    submitAnswer --> showResultAndFeedback[Show Result and Feedback]
    showResultAndFeedback --> nextQuestion[Next Question]
    showResultAndFeedback --> practiceSession[End Practice Session]
    practice -- click back --> practiceSession[End Practice Session]
```

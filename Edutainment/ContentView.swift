import SwiftUI

struct Question {
    let left: Int
    let right: Int
    var text: String { "\(left) × \(right) = ?" }
    var answer: Int { left * right }
}

struct ContentView: View {
    @State private var multiplicationVariant = 1
    @State private var questionsAmount: Int = 5
    
    // Quiz state
    @State private var questions: [Question] = []
    @State private var currentQuestionIndex: Int = 0
    @State private var userAnswer: String = ""
    @State private var score: Int = 0
    @State private var quizActive: Bool = false
    @State private var quizFinished: Bool = false
    
    var body: some View {
        VStack {
            if quizActive {
                if currentQuestionIndex < questions.count {
                    Text("Question \(currentQuestionIndex + 1) of \(questions.count)")
                        .font(.headline)
                        .padding(.bottom)
                    Text(questions[currentQuestionIndex].text)
                        .font(.title)
                        .padding(.bottom)
                    TextField("Your answer", text: $userAnswer)
                        .keyboardType(.numberPad)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .frame(width: 100)
                        .multilineTextAlignment(.center)
                        .padding(.bottom)
                    Button("Next") {
                        checkAnswer()
                    }
                    .padding()
                } else {
                    Text("Quiz finished!")
                        .font(.title)
                        .padding(.bottom)
                    Text("Your score: \(score) / \(questions.count)")
                        .font(.headline)
                        .padding(.bottom)
                    Button("Restart") {
                        resetQuiz()
                    }
                }
            } else {
                Section {
                    Text("Select multiplication variant:")
                    Stepper(
                        "Multiplication variant: \(multiplicationVariant)",
                        value: $multiplicationVariant,
                        in: 1...12
                    )
                }
                Spacer()
                Section {
                    Text("How many questions would like to answer?")
                    Picker("Liczba pytań", selection: $questionsAmount) {
                        Text("5").tag(5)
                        Text("10").tag(10)
                        Text("15").tag(15)
                    }
                    .pickerStyle(.segmented)
                }
                Spacer()
                Button("Start Quiz") {
                    startQuiz()
                }
                .font(.title2)
                .padding()
            }
        }
        .padding()
    }
    
    func startQuiz() {
        // Generate random questions for the selected variant
        var pool = (1...12).map { Question(left: multiplicationVariant, right: $0) }
        pool.shuffle()
        questions = Array(pool.prefix(questionsAmount))
        currentQuestionIndex = 0
        score = 0
        userAnswer = ""
        quizActive = true
        quizFinished = false
    }
    
    func checkAnswer() {
        let correct = questions[currentQuestionIndex].answer
        if Int(userAnswer) == correct {
            score += 1
        }
        userAnswer = ""
        currentQuestionIndex += 1
    }
    
    func resetQuiz() {
        quizActive = false
        quizFinished = false
        questions = []
        currentQuestionIndex = 0
        userAnswer = ""
        score = 0
    }
}

#Preview {
    ContentView()
}

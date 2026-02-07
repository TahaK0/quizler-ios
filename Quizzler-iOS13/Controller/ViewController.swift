

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var progressBar: UIProgressView!
    @IBOutlet weak var choice1: UIButton!
    @IBOutlet weak var choice2: UIButton!
    @IBOutlet weak var choice3: UIButton!
    @IBOutlet weak var scoreLabel: UILabel!
    
    let quiz = [
        Question(text: "Fransa'nın başkenti neresidir?", answer: "Paris", wrongAnswers: ["Ankara", "Berlin"]),
        Question(text: "Fatih Sultan Mehmet’in babası kimdir?", answer: "II. Murat", wrongAnswers: ["Yıldırım Beyazıt", "I. Mehmet"]),
        Question(text: "Hangi yabancı futbolcu Fenerbahçe forması giymiştir?", answer: "Schumacher", wrongAnswers: ["Simoviç", "Prekazi"]),
        Question(text: " Magna Carta hangi ülkenin kralıyla yapılmış bir sözleşmedir??", answer: "İngiltere", wrongAnswers: ["Fransa", "İspanya"]),
        Question(text: " Hangisi periyodik tabloda bulunan bir element değildir?", answer: "Su", wrongAnswers: ["Azot", "Oksijen"]),
        Question(text: "Hangisi tarihteki Türk devletlerinden biri değildir?", answer: "Emevi Devleti", wrongAnswers: ["Hun İmparatorluğu", "Avar Kağanlığı"]),
        Question(text: "Hangi ülke Asya kıtasındadır?", answer: "Singapur", wrongAnswers: ["Madagaskar", "Peru"]),
        Question(text: "ABD başkanlarından John Fitzgerald Kennedy’e suikast düzenleyerek öldüren kimdir?", answer: "Lee Harvey Oswald", wrongAnswers: ["Clay Shaw", "Jack Ruby"]),
        Question(text: "Hangisi Kanuni Sultan Süleyman’ın eşidir?", answer: "Hürrem Sultan", wrongAnswers: ["Kösem Sultan", "Kösem Sultan"]),
        Question(text: "Hangisi bir hücrede bulunan organeldir?", answer: "Lizozom", wrongAnswers: ["RNA", "DNA"]),
        Question(text: "Tarihçilerin Kutbu olarak bilinen dünyaca ünlü tarihçimiz kimdir?", answer: "Halil İnalcık", wrongAnswers: ["Mehmet Fuat Köprülü", "İlber Ortaylı"]),
        Question(text: "Fransız İhtilali kaç yılında gerçekleşmiştir?", answer: "1789-1799", wrongAnswers: ["1768-1787", "1876-1889"]),
        Question(text: "Hangi hayvan memeli değildir?", answer: "Penguen", wrongAnswers: ["Yarasa", "Yunus"]),
        Question(text: "Hangisi kuvvet birimidir?", answer: "Newton", wrongAnswers: ["Pascal", "Joule"]),
        Question(text: " Bir dönem Pelé, Franz Beckenbauer, Carlos Alberto ve Yasin Özdenak ‘ın da oynadığı ABD futbol takımı hangisidir?", answer: "New York Cosmos", wrongAnswers: ["DC United", "Los Angeles Galaxy"]),
        Question(text: "Osmanlı’da Lale devri hangi padişah döneminde yaşamıştır?", answer: "III. Ahmet", wrongAnswers: ["IV. Murat", "III. Selim"]),
        Question(text: "Hangisi Kurtuluş Savaşı sırasında gerçekleşmiştir?", answer: "İnönü Zaferi", wrongAnswers: ["Çanakkale Zaferi", "Kut'ul Amare Zaferi"]),
        Question(text: "Türk ordusunun ve Türk Kara Kuvvetlerinin kuruluşu hangi yıl kabul edilir?", answer: "M.O 209", wrongAnswers: ["1071", "1923"]),
        Question(text: "Osmanlı İmparatorluğu yaklaşık kac asır hüküm sürmüştür?", answer: "6", wrongAnswers: ["7", "5"]),
        Question(text: "Hangisi tarihteki Rus devlet yöneticilerinden biridir?", answer: "Deli Petro", wrongAnswers: ["Sezar", "Tayyip"]),
        Question(text: "Hangi Ülkenin İki Tane Başkenti Vardır?", answer: "Güney Afrika", wrongAnswers: ["Senegal", "El Salvador"]),
        
    ]
    
    var questionNumber = 0
    var score = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateUI()
    }
    
    func feedbackVibrate() {
        let feedbackGenerator = UINotificationFeedbackGenerator()
        feedbackGenerator.notificationOccurred(.success)
    }
    
    func feedbackVibrateWrong(){
        let feedbackOlustur = UINotificationFeedbackGenerator()
        feedbackOlustur.notificationOccurred(.error)
    }
    
    
    
    @IBAction func answerButtonPressed(_ sender: UIButton) {
        let userAnswer = sender.currentTitle // true or false
        let actualAnswer = quiz[questionNumber].answer
        
        if userAnswer == actualAnswer {
            
            score += 1 // Increment the score
            feedbackVibrate()
            
        }else{
            
            feedbackVibrateWrong()
        }
        moveToNextQuestion() // Move to the next question
        
    }
    
    func moveToNextQuestion() {
        questionNumber += 1
        
        if questionNumber >= quiz.count {
            questionNumber = 0
                    updateUI()
                       
            performSegue(withIdentifier: "goToResult", sender: nil)
            score = 0
            return
        }
        
        updateUI()
    }
    
    
    func updateUI() {
        questionLabel.text = quiz[questionNumber].text
        progressBar.progress = Float(questionNumber) / Float(quiz.count)
        
        UIView.transition(with: questionLabel, duration: 0.3, options: .transitionFlipFromTop, animations: {
            self.questionLabel.text = self.quiz[self.questionNumber].text
        }, completion: nil)
        
        
        var answers = quiz[questionNumber].wrongAnswers
        answers.append(quiz[questionNumber].answer)
        answers.shuffle()
        
        
        
        choice1.setTitle(answers[0], for: .normal)
        choice2.setTitle(answers[1], for: .normal)
        choice3.setTitle(answers[2], for: .normal)
        
        scoreLabel.text = "Skor: \(score)"
        
    }
    
    
    
    
    
    
    
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToResult" {
            let destinationVC = segue.destination as! SecondViewController /// Ikinci ekranin UIViewController'ina geciyor.
            destinationVC.score = String(score)
        }
       
      }
    }
    
    struct Question {
        let text: String
        let answer: String
        let wrongAnswers: [String]
    }



























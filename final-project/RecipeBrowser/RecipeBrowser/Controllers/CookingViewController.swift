//
//  CookingViewController.swift
//  RecipeBrowser
//
//  Created by Aigerim Karimova on 19.12.2026.
//

import UIKit

final class CookingViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet private weak var stepNumberLabel: UILabel!
    @IBOutlet private weak var progressView: UIProgressView!
    @IBOutlet private weak var stepTextLabel: UILabel!
    @IBOutlet private weak var timerLabel: UILabel!
    @IBOutlet private weak var backButton: UIButton!
    @IBOutlet private weak var nextButton: UIButton!

    // MARK: - Properties
    var steps: [String] = []
    var recipeName = ""
    var onFinish: ((Int) -> Void)?   // passed on to the finish screen

    private var currentIndex = 0
    private var timer: Timer?
    private let stepSeconds = 300
    private var secondsLeft = 300

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        title = recipeName
        showStep()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        stopTimer()
    }

    // MARK: - Steps
    private func showStep() {
        guard !steps.isEmpty else {
            stepTextLabel.text = "This recipe has no steps."
            return
        }
        stepNumberLabel.text = "Step \(currentIndex + 1) of \(steps.count)"
        progressView.progress = Float(currentIndex + 1) / Float(steps.count)
        stepTextLabel.text = steps[currentIndex]
        backButton.isEnabled = currentIndex > 0
        nextButton.configuration?.title = currentIndex == steps.count - 1 ? "Finish" : "Next"
        resetTimer()
    }

    // MARK: - Timer
    private func resetTimer() {
        stopTimer()
        secondsLeft = stepSeconds
        updateTimerLabel()
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }

    private func updateTimerLabel() {
        timerLabel.text = String(format: "%02d:%02d", secondsLeft / 60, secondsLeft % 60)
    }

    @objc private func tick() {
        guard secondsLeft > 0 else {
            stopTimer()
            return
        }
        secondsLeft -= 1
        updateTimerLabel()
    }

    // MARK: - Actions
    @IBAction private func startTimerTapped(_ sender: UIButton) {
        guard timer == nil else { return }
        timer = Timer.scheduledTimer(timeInterval: 1, target: self,
                                     selector: #selector(tick), userInfo: nil, repeats: true)
    }

    @IBAction private func resetTimerTapped(_ sender: UIButton) {
        resetTimer()
    }

    @IBAction private func backTapped(_ sender: UIButton) {
        guard currentIndex > 0 else { return }
        currentIndex -= 1
        showStep()
    }

    @IBAction private func nextTapped(_ sender: UIButton) {
        if currentIndex < steps.count - 1 {
            currentIndex += 1
            showStep()
        } else {
            performSegue(withIdentifier: "showFinish", sender: nil)
        }
    }

    @IBAction private func closeTapped(_ sender: UIBarButtonItem) {
        dismiss(animated: true)
    }

    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard let finish = segue.destination as? FinishViewController else { return }
        finish.recipeName = recipeName
        finish.onFinish = onFinish
    }
}

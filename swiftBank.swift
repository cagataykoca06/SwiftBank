struct SwiftBank {
    
    
    static let depositBonusRate = 0.01
    
    private var balance: Double = 0 {
        didSet {
            if balance < 100 {
                displayLowBalanceMessage()
            }
        }
    }
    
    private let password: String
        
    init(initialDeposit: Double, password: String) {
        self.password = password
        makeDeposit(ofAmount: initialDeposit)
    }
    
    mutating func makeDeposit(ofAmount depositAmount: Double) {
        let depositWithBonus = finalDepositWithBonus(fromInitialDeposit: depositAmount)
        print("Making a $\(depositWithBonus) deposit")
        self.balance += depositWithBonus
    }
    
    mutating func makeWithdrawal(ofAmount withdrawalAmount: Double, usingPassword password: String) {
        if !isValid(password) {
            print("Error: Invalid password. Cannot make withdrawal.")
            return
        }
        print("Making a $\(withdrawalAmount) withdrawal.")
        self.balance -= withdrawalAmount
    }
    
    func displayBalance(usingPassword password: String) {
        if !isValid(password) {
            print("Error: Invalid password. Cannot retrieve balance.")
            return
        }
        print("Your current balance is $\(balance).")
    }
 
    private func finalDepositWithBonus(fromInitialDeposit deposit: Double) -> Double {
        return deposit + (deposit * SwiftBank.depositBonusRate)
    }
    
    private func isValid(_ enteredPassword: String) -> Bool {
        return password == enteredPassword
    }
    
    private func displayLowBalanceMessage() {
        print("Alert: Your balance is under $100.")
    }
}



var myAccount = SwiftBank(initialDeposit: 500, password: "Idlelove")
myAccount.makeDeposit(ofAmount: 50)
myAccount.makeWithdrawal(ofAmount: 100, usingPassword: "Idlelove")
myAccount.displayBalance(usingPassword: "Idlelove")
myAccount.makeDeposit(ofAmount: 900)








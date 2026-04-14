CREATE TABLE Wallets (
    WalletID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    Balance DECIMAL(15, 2) DEFAULT 0.00,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT UQ_CustomerWallet UNIQUE (CustomerID),
    CONSTRAINT CHK_Balance_NonNegative CHECK (Balance >= 0)
);

CREATE TABLE TransactionHistory (
    TransactionID VARCHAR(50) PRIMARY KEY,
    WalletID INT NOT NULL,
    TransactionType ENUM('DEPOSIT', 'WITHDRAW', 'PAYMENT') NOT NULL,
    Amount DECIMAL(15, 2) NOT NULL,
    TransactionDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    Status VARCHAR(20) DEFAULT 'PENDING',
    CONSTRAINT FK_Transaction_Wallet FOREIGN KEY (WalletID) REFERENCES Wallets(WalletID),
    CONSTRAINT CHK_Amount_Positive CHECK (Amount > 0),
    -- trạng thái
    CONSTRAINT CHK_Status_Enum CHECK (Status IN ('PENDING', 'SUCCESS', 'FAILED'))
);

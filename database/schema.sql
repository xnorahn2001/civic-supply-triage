CREATE TABLE Centers (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(120) NOT NULL,
    City NVARCHAR(60) NOT NULL,
    Latitude DECIMAL(9,6) NOT NULL,
    Longitude DECIMAL(9,6) NOT NULL
);

CREATE TABLE SurplusItems (
    Id INT PRIMARY KEY IDENTITY(1,1),
    CenterId INT NOT NULL FOREIGN KEY REFERENCES Centers(Id),
    ItemName NVARCHAR(120) NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity >= 0),
    ExpiryDate DATE NOT NULL,
    Category NVARCHAR(50) NOT NULL, -- مثال: دواء، مستلزمات، إغاثة
    CreatedAt DATETIME2 DEFAULT SYSUTCDATETIME()
);

CREATE TABLE Requests (
    Id INT PRIMARY KEY IDENTITY(1,1),
    CenterId INT NOT NULL FOREIGN KEY REFERENCES Centers(Id),
    ItemName NVARCHAR(120) NOT NULL,
    QuantityNeeded INT NOT NULL CHECK (QuantityNeeded > 0),
    UrgencyLevel INT NOT NULL CHECK (UrgencyLevel BETWEEN 1 AND 3), -- 3 = حرج جدًا
    Status NVARCHAR(20) NOT NULL DEFAULT 'Pending', -- Pending, Matched, Fulfilled
    CreatedAt DATETIME2 DEFAULT SYSUTCDATETIME()
);

CREATE TABLE Allocations (
    Id INT PRIMARY KEY IDENTITY(1,1),
    RequestId INT NOT NULL FOREIGN KEY REFERENCES Requests(Id),
    SurplusItemId INT NOT NULL FOREIGN KEY REFERENCES SurplusItems(Id),
    AllocatedQty INT NOT NULL CHECK (AllocatedQty > 0),
    PriorityScore DECIMAL(5,2) NOT NULL,
    AllocatedAt DATETIME2 DEFAULT SYSUTCDATETIME()
);

CREATE INDEX IX_Surplus_Expiry ON SurplusItems(ExpiryDate);
CREATE INDEX IX_Requests_Status_Urgency ON Requests(Status, UrgencyLevel DESC);

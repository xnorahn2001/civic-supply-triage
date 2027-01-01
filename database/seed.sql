INSERT INTO Centers (Name, City, Latitude, Longitude) VALUES
(N'مركز الملك فهد الطبي', N'الرياض', 24.687730, 46.721850),
(N'مركز طوارئ الشمال', N'الرياض', 24.810500, 46.630100),
(N'مركز حائل الصحي المركزي', N'حائل', 27.511410, 41.720820),
(N'مركز إمداد الشرقية', N'الدمام', 26.420680, 50.088790);

INSERT INTO SurplusItems (CenterId, ItemName, Quantity, ExpiryDate, Category) VALUES
(1, N'أنسولين سريع المفعول', 120, DATEADD(DAY, 5, CAST(GETUTCDATE() AS DATE)), N'دواء'),
(2, N'محاليل وريدية 500 مل', 300, DATEADD(DAY, 20, CAST(GETUTCDATE() AS DATE)), N'مستلزمات'),
(3, N'أكياس ضمادات معقمة', 500, DATEADD(DAY, 60, CAST(GETUTCDATE() AS DATE)), N'إغاثة'),
(4, N'أنسولين سريع المفعول', 80, DATEADD(DAY, 12, CAST(GETUTCDATE() AS DATE)), N'دواء');

INSERT INTO Requests (CenterId, ItemName, QuantityNeeded, UrgencyLevel, Status) VALUES
(2, N'أنسولين سريع المفعول', 50, 3, 'Pending'),
(3, N'محاليل وريدية 500 مل', 100, 2, 'Pending'),
(1, N'أكياس ضمادات معقمة', 150, 1, 'Pending');

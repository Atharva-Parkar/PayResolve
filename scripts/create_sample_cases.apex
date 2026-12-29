// Run once as anonymous Apex (Web Console or Developer Console), after deploying the metadata.
Id q = [SELECT Id FROM Group WHERE Type = 'Queue' AND DeveloperName = 'Payment_Support' LIMIT 1].Id;
Id me = UserInfo.getUserId();
insert new List<Case>{
    new Case(Subject = 'Autopay declined', Status = 'New', Priority = 'Medium', Origin = 'Web', Issue_Type__c = 'Payment Failed', Payment_Amount__c = 412.50, Transaction_Reference__c = 'TXN-1001', OwnerId = q),
    new Case(Subject = 'Card payment rejected', Status = 'Working', Priority = 'Medium', Origin = 'Web', Issue_Type__c = 'Payment Failed', Payment_Amount__c = 289.99, Transaction_Reference__c = 'TXN-1002', OwnerId = me),
    new Case(Subject = 'Bank transfer returned', Status = 'Escalated', Priority = 'Low', Origin = 'Web', Issue_Type__c = 'Payment Failed', Payment_Amount__c = 525.00, Transaction_Reference__c = 'TXN-1003', OwnerId = q),
    new Case(Subject = 'One-time payment timed out', Status = 'Closed', Priority = 'Medium', Origin = 'Web', Issue_Type__c = 'Payment Failed', Payment_Amount__c = 150.00, Transaction_Reference__c = 'TXN-1004', OwnerId = me),
    new Case(Subject = 'Charged twice this month', Status = 'New', Priority = 'High', Origin = 'Web', Issue_Type__c = 'Incorrect Payment', Payment_Amount__c = 389.20, Transaction_Reference__c = 'TXN-1005', OwnerId = q),
    new Case(Subject = 'Wrong amount withdrawn', Status = 'Working', Priority = 'Medium', Origin = 'Web', Issue_Type__c = 'Incorrect Payment', Payment_Amount__c = 610.75, Transaction_Reference__c = 'TXN-1006', OwnerId = me),
    new Case(Subject = 'Payment applied to wrong account', Status = 'Closed', Priority = 'Low', Origin = 'Web', Issue_Type__c = 'Incorrect Payment', Payment_Amount__c = 300.00, Transaction_Reference__c = 'TXN-1007', OwnerId = q),
    new Case(Subject = 'Cannot sign in to portal', Status = 'New', Priority = 'Low', Origin = 'Web', Issue_Type__c = 'Account Issue', OwnerId = me),
    new Case(Subject = 'Mailing address is outdated', Status = 'Working', Priority = 'Low', Origin = 'Web', Issue_Type__c = 'Account Issue', OwnerId = q),
    new Case(Subject = 'Autopay settings not saving', Status = 'New', Priority = 'Medium', Origin = 'Web', Issue_Type__c = 'Account Issue', OwnerId = me)
};

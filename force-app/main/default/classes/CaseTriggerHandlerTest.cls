@IsTest
private class CaseTriggerHandlerTest {
    @IsTest
    static void testUpdateDescriptionByOrigin() {
        List<Case> caseList = new List<Case>{
            new Case(Subject = 'Web Case', Origin = 'Web', Status = 'New'),
            new Case(Subject = 'Phone Case', Origin = 'Phone', Status = 'New'),
            new Case(Subject = 'Email Case', Origin = 'Email', Status = 'New'),
            new Case(Subject = 'Other Case', Origin = 'Chat', Status = 'New')
        };

        Test.startTest();
        CaseTriggerHandler.updateDescription(caseList);
        Test.stopTest();

        System.assertEquals('This case is created from Web', caseList[0].Description, 'Web origin description mismatch');
        System.assertEquals('This case is created from Phone', caseList[1].Description, 'Phone origin description mismatch');
        System.assertEquals('This case is created from Email', caseList[2].Description, 'Email origin description mismatch');
        System.assertEquals(null, caseList[3].Description, 'Unexpected description for non-mapped origin');
    }
}

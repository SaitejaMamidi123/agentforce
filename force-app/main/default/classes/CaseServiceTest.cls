@IsTest
private class CaseServiceTest {
    @IsTest
    static void testGetCasesReturnsInsertedCases() {
        List<Case> seedCases = new List<Case>{
            new Case(Subject = 'Service Test Case 1', Origin = 'Web', Status = 'New'),
            new Case(Subject = 'Service Test Case 2', Origin = 'Phone', Status = 'New')
        };
        insert seedCases;

        Test.startTest();
        List<Case> result = CaseService.getCases();
        Test.stopTest();

        System.assertNotEquals(null, result, 'Result should not be null');
        System.assert(result.size() >= 2, 'Expected at least two cases in result');

        Set<String> subjects = new Set<String>();
        for (Case c : result) {
            subjects.add(c.Subject);
        }

        System.assert(subjects.contains('Service Test Case 1'), 'Expected first test case subject');
        System.assert(subjects.contains('Service Test Case 2'), 'Expected second test case subject');
    }
}

@isTest
public class CaseReaderSharingTest {
    @isTest
    static void testCaseVisibilityForUsers() {
        Profile standardProfile = [SELECT Id FROM Profile WHERE UserType = 'Standard' LIMIT 1];

        User user1 = createUser(standardProfile.Id, 'u1');
        User user2 = createUser(standardProfile.Id, 'u2');

        List<Case> seedCases = new List<Case>();
        for (Integer i = 0; i < 12; i++) {
            Id ownerId = Math.mod(i, 2) == 0 ? user1.Id : user2.Id;
            seedCases.add(new Case(
                Subject = 'Sharing Test Case ' + i,
                Origin = 'Web',
                Status = 'New',
                OwnerId = ownerId
            ));
        }
        insert seedCases;

        System.runAs(user1) {
            List<List<Case>> withShareResult = CaseReader.getCases();
            List<List<Case>> withoutShareResult = CaseReaderWithoutShare.getCases();

            Integer withShareCount = withShareResult.isEmpty() ? 0 : withShareResult[0].size();
            Integer withoutShareCount = withoutShareResult.isEmpty() ? 0 : withoutShareResult[0].size();

            System.assertNotEquals(null, withShareResult, 'CaseReader should return a non-null value.');
            System.assertNotEquals(null, withoutShareResult, 'CaseReaderWithoutShare should return a non-null value.');
            System.assert(withShareCount <= 10, 'CaseReader should respect the LIMIT 10 query constraint.');
            System.assertEquals(10, withoutShareCount, 'CaseReaderWithoutShare should return 10 records based on the query limit.');
            System.assert(withoutShareCount >= withShareCount,
                'Without-sharing result should not be smaller than with-sharing result.');
        }
    }

    private static User createUser(Id profileId, String key) {
        String uniquePart = String.valueOf(DateTime.now().getTime()) + key;
        User u = new User(
            FirstName = 'Test',
            LastName = 'User' + key,
            Alias = ('t' + key).left(8),
            Email = 'test+' + uniquePart + '@example.com',
            Username = 'test+' + uniquePart + '@example.com',
            TimeZoneSidKey = 'America/Los_Angeles',
            LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US',
            ProfileId = profileId
        );
        insert u;
        return u;
    }
}
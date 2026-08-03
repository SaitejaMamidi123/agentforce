@IsTest
private class TriggerHelperTest {
    @IsTest
    static void testIsFirstRunFlagIsMutable() {
        System.assertEquals(true, TriggerHelper.isFirstRun, 'Expected initial flag value to be true');

        TriggerHelper.isFirstRun = false;
        System.assertEquals(false, TriggerHelper.isFirstRun, 'Expected flag to update to false');

        TriggerHelper.isFirstRun = true;
        System.assertEquals(true, TriggerHelper.isFirstRun, 'Expected flag to reset to true');
    }
}

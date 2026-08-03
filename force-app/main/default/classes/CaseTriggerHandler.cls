public class CaseTriggerHandler {
 public static void updateDescription(List<Case> caseList) {
 
        for (Case c : caseList) {
 
            if (c.Origin == 'Web') {
                c.Description = 'This case is created from Web';
            }
            else if (c.Origin == 'Phone') {
                c.Description = 'This case is created from Phone';
            }
            else if (c.Origin == 'Email') {
                c.Description = 'This case is created from Email';
            }
 
        }
    }

}
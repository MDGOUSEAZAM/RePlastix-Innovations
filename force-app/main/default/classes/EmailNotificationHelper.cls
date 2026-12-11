public class EmailNotificationHelper {

    public static void sendRestockNotification(List<Re_Plastic_Innovations_Restock_Request__c> restockRequests) {
        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();

        for (Re_Plastic_Innovations_Restock_Request__c restock : restockRequests) {
            Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
            email.setSubject('Restock Request Approved');
            email.setToAddresses(new List<String>{ 'shaikmdgouseazam@gmail.com' });
            email.setPlainTextBody('The restock request for product ' + restock.Product__c +
                ' has been approved and the stock has been updated.');
            emails.add(email);
        }

        if (!emails.isEmpty()) {
            Messaging.sendEmail(emails);
        }
    }
}
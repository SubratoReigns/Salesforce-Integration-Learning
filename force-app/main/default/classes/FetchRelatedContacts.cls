@RestResource(urlMapping='/Account/*')
global class FetchRelatedContacts {
	
    @HttpGet
    global static AccountWrapper getRelatedContacts(){
        RestRequest req = RestContext.request;
        String accId = req.requestURI.substring(req.requestURI.lastIndexOf('/')+1); //understand it
        
        if(String.isBlank(accId)){
            throw new UnhandledException('Account Id provided is blank');
        }
        Account account = [SELECT Id,Name FROM Account WHERE Id = :accId];
        
        if(account == null){
            throw new UnhandledException('No Account found with this account Id');
        }
        List<Contact> contactList = [SELECT Id, Name FROM Contact WHERE AccountId =: account.Id];
        AccountWrapper accData = new AccountWrapper();
        accData.AccountName = account.Name;
        accData.contactDetails = contactList;
        return accData;
    }
    
    global class AccountWrapper{
        public String AccountName{get;set;}
        public List<Contact> contactDetails{get;set;}
    }
    
    global class UnhandledException extends Exception{}
}
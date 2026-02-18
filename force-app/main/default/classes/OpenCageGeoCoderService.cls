public with sharing class OpenCageGeoCoderService {
    public static void reverseGeoCoding(String accountId) {
         //get Latitude and Longitude For the given Account
        Account accountRec = [SELECT id, Location__Latitude__s, Location__Longitude__s
                            FROM Account 
                            WHERE id =: accountId
                            AND Location__Latitude__s != null
                            AND Location__Longitude__s != null 
                            LIMIT 1 ];
        //prepare the query parameters for the API request
        String queryParams = accountRec.Location__Latitude__s + ',' + accountRec.Location__Longitude__s ;
        System.System.debug('Query Parameters: ' + queryParams);
         //Step 1: prepare the request
    HttpRequest req = new HttpRequest();
    //1.1 Set the endpoint URL for the API
    req.setEndpoint(System.Label.OpenCage_API_URL + '?key=' + System.Label.OpenCage_API_Key + '&q=' + queryParams + '&pretty=1');
    //1.2 Set the HTTP method and headers
    req.setHeader('content-type', 'application/json');
    req.setMethod('GET');
    //Step 2 : send the request
    Http http = new Http();
    try {
    HttpResponse res = http.send(req);
    //Step 3 : process the response
    String responseBody = res.getBody();
    Integer statusCode = res.getStatusCode();
    String status = res.getStatus();
    if (statusCode == 200 ) {
        OpenCageReverseResponse Wrapper = (OpenCageReverseResponse) System.JSON.deserialize(responseBody, OpenCageReverseResponse.class);
        if(Wrapper?.results?.size() > 0) {
            OpenCageReverseResponse.results reslt = Wrapper.results.get(0);
            //update Account
            accountRec.BillingStreet = reslt?.components?.road;
            accountRec.BillingCity = reslt?.components?.city;
            accountRec.BillingState = reslt?.components?.state;
            accountRec.BillingCountry = reslt?.components?.country;
            update accountRec;

        } else {
        
        }
    }else {
        //Error Handling ...
    }

        
    } catch (Exception ex) { 
        System.System.debug('Error occurred: ' + ex.getMessage());
        
    } 

    }
}
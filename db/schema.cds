namespace vinod;
using { managed, Currency } from '@sap/cds/common';

 type Status: String enum { pending; Approved; Rejected}
 entity SalesOrderApproval : managed {
    key ID : UUID;
    salesOrderID:String;
    salesOrg:String;
    soldToParty: String;
    netValue: Integer;
    currency: Currency;
    approvalStatus: Status;
    approverComment: String;
    createdBy:String;
    createdAt: String;
 }
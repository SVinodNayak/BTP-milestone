using { vinod as db } from '../db/schema';
using { ZAPI_SALES_ORDER_SRV } from './external/ZAPI_SALES_ORDER_SRV';
 

service CatalogService @(requires: 'authenticated-user') {
   // Expose the external entity first
   entity A_SalesOrder as projection on ZAPI_SALES_ORDER_SRV.A_SalesOrder {
     key SalesOrder,
     SalesOrderType,
     SalesOrganization,
     DistributionChannel,
     OrganizationDivision,
     SoldToParty,
     PurchaseOrderByCustomer
   };
   
   @odata.draft.enabled
  //  @(restrict: [
  //    { grant: ['READ'], to: 'Employee' },
  //    { grant: ['*'], to: 'Manager' }
  //  ])
   entity SalesOrderApproval as projection on db.SalesOrderApproval {
     key ID,
     salesOrderID,
     salesOrg,
     soldToParty,
     netValue,
     salesOrder : Association to A_SalesOrder
       on salesOrder.SalesOrder = salesOrderID
   }actions{
    @(
        requires: 'Manager',
        Common.SideEffects.TargetEntities: [SalesOrderApproval]
      )
     
        action approveSalesOrder(value:String) returns SalesOrderApproval;

        @(
              requires: 'Manager',
                    Common.SideEffects.TargetEntities: [SalesOrderApproval]
                        )
        action rejectSalesOrder(value:String) returns SalesOrderApproval;
    };
 
   }
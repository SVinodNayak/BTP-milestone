using CatalogService as service from '../../srv/service';
annotate service.SalesOrderApproval with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'salesOrderID',
                Value : salesOrderID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'salesOrg',
                Value : salesOrg,
            },
            {
                $Type : 'UI.DataField',
                Label : 'soldToParty',
                Value : soldToParty,
            },
            {
                $Type : 'UI.DataField',
                Label : 'netValue',
                Value : netValue,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'salesOrderID',
            Value : salesOrderID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'salesOrg',
            Value : salesOrg,
        },
        {
            $Type : 'UI.DataField',
            Label : 'soldToParty',
            Value : soldToParty,
        },
        {
            $Type : 'UI.DataField',
            Label : 'netValue',
            Value : netValue,
        },
         {
      $Type  : 'UI.DataFieldForAction',
      Label  : 'Approve',
      Action : 'CatalogService.Approve',
      Inline : true
    },
    {
      $Type  : 'UI.DataFieldForAction',
      Label  : 'Reject',
      Action : 'CatalogService.Reject',
      Inline : true
    }
    ],
    UI.SelectionFields : [
        ID,
        salesOrderID,
        salesOrder.DistributionChannel,
    ],
    UI.Identification : [
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'CatalogService.approveSalesOrder',
            Label : 'approveSalesOrder',
            Determining : true,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'CatalogService.rejectSalesOrder',
            Label : 'rejectSalesOrder',
            Determining : true,
        },
    ],
);

annotate service.SalesOrderApproval with {
    ID @Common.Label : 'ID'
};

annotate service.SalesOrderApproval with {
    salesOrderID @Common.Label : 'salesOrderID'
};

annotate service.A_SalesOrder with {
    DistributionChannel @Common.Label : 'salesOrder/DistributionChannel'
};


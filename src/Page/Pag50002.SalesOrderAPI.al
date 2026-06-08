page 81006 SalesOrderAPI
{
    PageType = API;
    SourceTable = "Sales Staging Header";
    APIPublisher = 'velvotix';
    APIGroup = 'salesstaging';
    APIVersion = 'v2.0';
    EntityName = 'salesheaderstaging';
    EntitySetName = 'salesheaderstagings';
    DelayedInsert = true;
    SourceTableView = where("Document Type" = filter(Order));

    layout
    {
        area(Content)
        {
            repeater(Group)
            {

                // SYSTEM

                field(documentType; Rec."Document Type") { }
                field("DocumentNo"; Rec."Document No.")
                {

                }
                field(status; Rec.Status) { }
                field(sourceSystem; Rec."Source System") { }
                field(errorMessage; Rec."Error Message") { }
                field(createdDateTime; Rec."Created Date-Time") { }


                // CORE

                field(externalOrderNo; Rec."External Order No.") { }
                field(customerNo; Rec."Customer No.") { }
                field(orderDate; Rec."Order Date") { }
                field(postingDate; Rec."Posting Date") { }


                // SELL-TO

                field(sellToName; Rec."Sell-to Name") { }
                field(sellToAddress; Rec."Sell-to Address") { }
                field(sellToAddress2; Rec."Sell-to Address 2") { }
                field(sellToCity; Rec."Sell-to City") { }
                field(sellToCounty; Rec."Sell-to County") { }
                field(sellToPostCode; Rec."Sell-to Post Code") { }
                field(sellToCountry; Rec."Sell-to Country/Region Code") { }
                field(sellToContact; Rec."Sell-to Contact") { }
                field(sellToPhone; Rec."Sell-to Phone No.") { }
                field(sellToEmail; Rec."Sell-to Email") { }


                // SHIP-TO

                field(useDefaultShipTo; Rec."Use Default Ship-to") { }
                field(shipToCode; Rec."Ship-to Code") { }
                field(shipToName; Rec."Ship-to Name") { }
                field(shipToAddress; Rec."Ship-to Address") { }
                field(shipToAddress2; Rec."Ship-to Address 2") { }
                field(shipToCity; Rec."Ship-to City") { }
                field(shipToCounty; Rec."Ship-to County") { }
                field(shipToPostCode; Rec."Ship-to Post Code") { }
                field(shipToCountry; Rec."Ship-to Country/Region Code") { }
                field(shipToContact; Rec."Ship-to Contact") { }
                field(shipToPhone; Rec."Ship-to Phone No.") { }
                field(shipToEmail; Rec."Ship-to Email") { }


                // BILL-TO

                field(billToCustomerNo; Rec."Bill-to Customer No.") { }
                field(useCustomBillTo; Rec."Use Custom Bill-to Address") { }
                field(billToName; Rec."Bill-to Name") { }
                field(billToAddress; Rec."Bill-to Address") { }
                field(billToAddress2; Rec."Bill-to Address 2") { }
                field(billToCity; Rec."Bill-to City") { }
                field(billToCounty; Rec."Bill-to County") { }
                field(billToPostCode; Rec."Bill-to Post Code") { }
                field(billToCountry; Rec."Bill-to Country/Region Code") { }
                field(billToContact; Rec."Bill-to Contact") { }
                field(billToPhone; Rec."Bill-to Phone No.") { }
                field(billToEmail; Rec."Bill-to Email") { }


                // FINANCE

                field(currencyCode; Rec."Currency Code") { }
                field(pricesIncludingVAT; Rec."Prices Including VAT") { }
                field(paymentTermsCode; Rec."Payment Terms Code") { }
                field(paymentMethodCode; Rec."Payment Method Code") { }
                field(vatBusPostingGroup; Rec."VAT Bus. Posting Group") { }
                part(lines; "Sales Line Staging API")
                {
                    ApplicationArea = all;
                    caption = 'lines';
                    // Multiplicity = Many;
                    EntityName = 'line';
                    //EntitySetName = 'ShipConfLines';
                    EntitySetName = 'lines';
                    SubPageLink = "Document Type" = field("Document Type"), "Document No." = field("Document No.");
                }
            }
        }
    }
}

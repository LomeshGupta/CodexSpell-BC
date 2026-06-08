table 81004 "Sales Staging Header"
{
    Caption = 'Sales Staging Header';
    DataClassification = ToBeClassified;

    fields
    {

        field(1; "Document No."; code[20])
        {
            Editable = false;
        }

        field(2; "External Order No."; Code[50]) { }

        field(3; "Customer No."; Code[20])
        {
            TableRelation = Customer."No.";

            trigger OnValidate()
            var
                Cust: Record Customer;
            begin
                if "Customer No." = '' then
                    exit;

                Cust.Get("Customer No.");

                // SELL-TO
                "Sell-to Name" := Cust.Name;
                "Sell-to Address" := Cust.Address;
                "Sell-to Address 2" := Cust."Address 2";
                "Sell-to City" := Cust.City;
                "Sell-to County" := Cust.County;
                "Sell-to Post Code" := Cust."Post Code";
                "Sell-to Country/Region Code" := Cust."Country/Region Code";
                "Sell-to Contact" := Cust.Contact;
                "Sell-to Phone No." := Cust."Phone No.";
                "Sell-to Email" := Cust."E-Mail";

                // FINANCE
                "Currency Code" := Cust."Currency Code";
                "Payment Terms Code" := Cust."Payment Terms Code";
                "Payment Method Code" := Cust."Payment Method Code";
                "VAT Bus. Posting Group" := Cust."VAT Bus. Posting Group";
                "Prices Including VAT" := Cust."Prices Including VAT";

                // BILL-TO CUSTOMER
                "Bill-to Customer No." := Cust."Bill-to Customer No.";

                // SHIP-TO DEFAULT
                if Cust."Ship-to Code" <> '' then begin
                    "Use Default Ship-to" := true;
                    Validate("Ship-to Code", Cust."Ship-to Code");
                end else
                    CopySellToToShipTo();

                // BILL-TO DEFAULT
                if not "Use Custom Bill-to Address" then
                    Validate("Bill-to Customer No.");
            end;
        }

        field(4; "Order Date"; Date) { }
        field(5; "Posting Date"; Date) { }


        // SELL-TO

        field(10; "Sell-to Name"; Text[100]) { }
        field(11; "Sell-to Address"; Text[100]) { }
        field(12; "Sell-to Address 2"; Text[100]) { }
        field(13; "Sell-to City"; Text[50]) { }
        field(14; "Sell-to County"; Text[50]) { }
        field(15; "Sell-to Post Code"; Code[20]) { }
        field(16; "Sell-to Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region".Code;
        }
        field(17; "Sell-to Contact"; Text[100]) { }
        field(18; "Sell-to Phone No."; Text[30]) { }
        field(19; "Sell-to Email"; Text[80]) { }


        // SHIP-TO

        field(30; "Ship-to Code"; Code[20])
        {
            TableRelation = "Ship-to Address".Code
                where("Customer No." = field("Customer No."));

            trigger OnValidate()
            var
                ShipTo: Record "Ship-to Address";
            begin
                if ("Ship-to Code" = '') or not "Use Default Ship-to" then begin
                    CopySellToToShipTo();
                    exit;
                end;

                ShipTo.Get("Customer No.", "Ship-to Code");

                "Ship-to Name" := ShipTo.Name;
                "Ship-to Address" := ShipTo.Address;
                "Ship-to Address 2" := ShipTo."Address 2";
                "Ship-to City" := ShipTo.City;
                "Ship-to County" := ShipTo.County;
                "Ship-to Post Code" := ShipTo."Post Code";
                "Ship-to Country/Region Code" := ShipTo."Country/Region Code";
                "Ship-to Contact" := ShipTo.Contact;
                "Ship-to Phone No." := ShipTo."Phone No.";
                "Ship-to Email" := ShipTo."E-Mail";
            end;
        }

        field(31; "Use Default Ship-to"; Boolean)
        {
            InitValue = true;

            trigger OnValidate()
            begin
                if "Use Default Ship-to" then
                    Validate("Ship-to Code")
                else
                    CopySellToToShipTo();
            end;
        }

        field(32; "Ship-to Name"; Text[100]) { }
        field(33; "Ship-to Address"; Text[100]) { }
        field(34; "Ship-to Address 2"; Text[100]) { }
        field(35; "Ship-to City"; Text[50]) { }
        field(36; "Ship-to County"; Text[50]) { }
        field(37; "Ship-to Post Code"; Code[20]) { }
        field(38; "Ship-to Country/Region Code"; Code[10]) { }
        field(39; "Ship-to Contact"; Text[100]) { }
        field(40; "Ship-to Phone No."; Text[30]) { }
        field(41; "Ship-to Email"; Text[80]) { }


        // BILL-TO

        field(50; "Bill-to Customer No."; Code[20])
        {
            TableRelation = Customer."No.";

            trigger OnValidate()
            var
                BillCust: Record Customer;
            begin
                if ("Bill-to Customer No." = '') or "Use Custom Bill-to Address" then
                    exit;

                BillCust.Get("Bill-to Customer No.");

                "Bill-to Name" := BillCust.Name;
                "Bill-to Address" := BillCust.Address;
                "Bill-to Address 2" := BillCust."Address 2";
                "Bill-to City" := BillCust.City;
                "Bill-to County" := BillCust.County;
                "Bill-to Post Code" := BillCust."Post Code";
                "Bill-to Country/Region Code" := BillCust."Country/Region Code";
                "Bill-to Contact" := BillCust.Contact;
                "Bill-to Phone No." := BillCust."Phone No.";
                "Bill-to Email" := BillCust."E-Mail";
            end;
        }

        field(51; "Use Custom Bill-to Address"; Boolean)
        {
            Caption = 'Enter Bill-to Address Manually';

            trigger OnValidate()
            begin
                if not "Use Custom Bill-to Address" then
                    Validate("Bill-to Customer No.");
            end;
        }

        field(52; "Bill-to Name"; Text[100]) { }
        field(53; "Bill-to Address"; Text[100]) { }
        field(54; "Bill-to Address 2"; Text[100]) { }
        field(55; "Bill-to City"; Text[50]) { }
        field(56; "Bill-to County"; Text[50]) { }
        field(57; "Bill-to Post Code"; Code[20]) { }
        field(58; "Bill-to Country/Region Code"; Code[10]) { }
        field(59; "Bill-to Contact"; Text[100]) { }
        field(60; "Bill-to Phone No."; Text[30]) { }
        field(61; "Bill-to Email"; Text[80]) { }


        // FINANCE

        field(70; "Currency Code"; Code[10])
        {
            TableRelation = Currency.Code;
        }

        field(71; "Prices Including VAT"; Boolean) { }

        field(72; "Payment Terms Code"; Code[20])
        {
            TableRelation = "Payment Terms".Code;
        }

        field(73; "Payment Method Code"; Code[20])
        {
            TableRelation = "Payment Method".Code;
        }

        field(74; "VAT Bus. Posting Group"; Code[20])
        {
            TableRelation = "VAT Business Posting Group".Code;
        }


        // STATUS / INTEGRATION

        field(90; Status; Enum "Sales Staging Status") { }
        field(91; "Source System"; Code[50]) { }
        field(92; "Error Message"; Text[250]) { }

        field(93; "Created Date-Time"; DateTime)
        {
            Editable = false;
        }
        field(94; "Document Type"; enum "Sales Document Type")
        {

        }
        field(95; "Processed Date-Time"; DateTime)
        {
            Editable = false;
        }
        field(96; "Posted Shipment No."; Code[20])
        {
            Editable = false;
        }
        field(97; "Posted Invoice No."; Code[20])
        {
            Editable = false;
        }
        field(98; "location Code"; Code[20])
        {
            TableRelation = Location;
        }
    }

    keys
    {
        key(PK; "Document Type", "Document No.") { Clustered = true; }
    }

    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        salrecset: Record "Sales & Receivables Setup";
    begin
        salrecset.get();
        "Created Date-Time" := CurrentDateTime;
        "Document No." := Noseries.GetNextNo(salrecset."Order Nos.");
        if "Document Type" = "Document Type"::Order then begin
            "Posted Shipment No." := Noseries.GetNextNo(salrecset."Posted Shipment Nos.");
            "Posted Invoice No." := Noseries.GetNextNo(salrecset."Posted Invoice Nos.");
        end;
        if "Document Type" = "Document Type"::Invoice then begin
            "Posted Invoice No." := Noseries.GetNextNo(salrecset."Posted Invoice Nos.");
        end;
    end;

    local procedure CopySellToToShipTo()
    begin
        "Ship-to Name" := "Sell-to Name";
        "Ship-to Address" := "Sell-to Address";
        "Ship-to Address 2" := "Sell-to Address 2";
        "Ship-to City" := "Sell-to City";
        "Ship-to County" := "Sell-to County";
        "Ship-to Post Code" := "Sell-to Post Code";
        "Ship-to Country/Region Code" := "Sell-to Country/Region Code";
        "Ship-to Contact" := "Sell-to Contact";
        "Ship-to Phone No." := "Sell-to Phone No.";
        "Ship-to Email" := "Sell-to Email";
    end;
}
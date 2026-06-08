codeunit 81001 "Sales staging Process"
{
    TableNo = "Sales Staging Header";
    trigger OnRun()
    begin
        TryProcessHeader(Rec);
    end;

    local procedure TryProcessHeader(var StagingHeader: Record "Sales Staging Header")
    var
        SalesHeader: Record "Sales Header";
    begin
        ValidateStagingHeader(StagingHeader);
        CreateSalesHeader(StagingHeader, SalesHeader);
        CreateSalesLines(StagingHeader, SalesHeader);
        SalesHeader.Ship := true;
        SalesHeader.Invoice := true;
        PostSalesOrder(SalesHeader);

        StagingHeader.Status := StagingHeader.Status::Processed;
        StagingHeader."Processed Date-Time" := CurrentDateTime;
        StagingHeader."Error Message" := '';
        StagingHeader.Modify();
    end;

    local procedure ValidateStagingHeader(StagingHeader: Record "Sales Staging Header")
    var
        Line: Record "Sales Staging Line";
    begin
        if StagingHeader."Customer No." = '' then
            Error('Customer No. is required.');
        Line.Reset();
        Line.SetRange("Document Type", StagingHeader."Document Type");
        Line.SetRange("Document No.", StagingHeader."Document No.");
        if not Line.FindFirst() then
            Error('At least one sales line is required.');
    end;

    procedure ValidateStagingHeaderUpdate(StagingHeader: Record "Sales Staging Header")
    var
        Line: Record "Sales Staging Line";
    begin
        if StagingHeader."Customer No." = '' then
            Error('Customer No. is required.');
        Line.Reset();
        Line.SetRange("Document Type", StagingHeader."Document Type");
        Line.SetRange("Document No.", StagingHeader."Document No.");
        if not Line.FindFirst() then
            Error('At least one sales line is required.');

        StagingHeader.Status := StagingHeader.Status::Validated;
        StagingHeader.Modify();
    end;

    local procedure CreateSalesHeader(
        StagingHeader: Record "Sales Staging Header";
        var SalesHeader: Record "Sales Header")
    begin
        SalesHeader.Init();
        SalesHeader."Document Type" := StagingHeader."Document Type";
        SalesHeader."No." := StagingHeader."Document No.";
        SalesHeader.Insert(true);

        SalesHeader.Validate("Sell-to Customer No.", StagingHeader."Customer No.");
        SalesHeader.Validate("External Document No.", StagingHeader."External Order No.");
        SalesHeader.Validate("Order Date", StagingHeader."Order Date");
        SalesHeader.Validate("Posting Date", StagingHeader."Posting Date");
        SalesHeader.Validate("Location Code", StagingHeader."location Code");

        SalesHeader.Validate("Sell-to Customer Name", StagingHeader."Sell-to Name");
        SalesHeader.Validate("Sell-to Address", StagingHeader."Sell-to Address");
        SalesHeader.Validate("Sell-to Address 2", StagingHeader."Sell-to Address 2");
        SalesHeader.Validate("Sell-to City", StagingHeader."Sell-to City");
        SalesHeader.Validate("Sell-to County", StagingHeader."Sell-to County");
        SalesHeader.Validate("Sell-to Post Code", StagingHeader."Sell-to Post Code");
        SalesHeader.Validate("Sell-to Country/Region Code", StagingHeader."Sell-to Country/Region Code");

        SalesHeader.Validate("Ship-to Name", StagingHeader."Ship-to Name");
        SalesHeader.Validate("Ship-to Address", StagingHeader."Ship-to Address");
        SalesHeader.Validate("Ship-to Address 2", StagingHeader."Ship-to Address 2");
        SalesHeader.Validate("Ship-to City", StagingHeader."Ship-to City");
        SalesHeader.Validate("Ship-to County", StagingHeader."Ship-to County");
        SalesHeader.Validate("Ship-to Post Code", StagingHeader."Ship-to Post Code");
        SalesHeader.Validate("Ship-to Country/Region Code", StagingHeader."Ship-to Country/Region Code");

        if StagingHeader."Use Custom Bill-to Address" then begin
            SalesHeader.Validate("Bill-to Name", StagingHeader."Bill-to Name");
            SalesHeader.Validate("Bill-to Address", StagingHeader."Bill-to Address");
            SalesHeader.Validate("Bill-to Address 2", StagingHeader."Bill-to Address 2");
            SalesHeader.Validate("Bill-to City", StagingHeader."Bill-to City");
            SalesHeader.Validate("Bill-to County", StagingHeader."Bill-to County");
            SalesHeader.Validate("Bill-to Post Code", StagingHeader."Bill-to Post Code");
            SalesHeader.Validate("Bill-to Country/Region Code", StagingHeader."Bill-to Country/Region Code");
        end else
            if StagingHeader."Bill-to Customer No." <> '' then
                SalesHeader.Validate("Bill-to Customer No.", StagingHeader."Bill-to Customer No.");

        SalesHeader.Validate("Currency Code", StagingHeader."Currency Code");
        SalesHeader.Validate("Prices Including VAT", StagingHeader."Prices Including VAT");
        SalesHeader.Validate("Payment Terms Code", StagingHeader."Payment Terms Code");
        SalesHeader.Validate("Payment Method Code", StagingHeader."Payment Method Code");
        SalesHeader.Validate("VAT Bus. Posting Group", StagingHeader."VAT Bus. Posting Group");
        if StagingHeader."Posted Invoice No." <> '' then
            SalesHeader.Validate("Posting No.", StagingHeader."Posted Invoice No.");
        if StagingHeader."Posted Shipment No." <> '' then
            SalesHeader.Validate("Shipping No.", StagingHeader."Posted Shipment No.");
        SalesHeader.Modify(true);
    end;

    local procedure CreateSalesLines(
        StagingHeader: Record "Sales Staging Header";
        SalesHeader: Record "Sales Header")
    var
        StagingLine: Record "Sales Staging Line";
        SalesLine: Record "Sales Line";
    begin
        StagingLine.Reset();
        StagingLine.SetRange("Document Type", StagingHeader."Document Type");
        StagingLine.SetRange("Document No.", StagingHeader."Document No.");

        if StagingLine.FindSet() then
            repeat
                SalesLine.Init();
                SalesLine."Document Type" := SalesLine."Document Type"::Order;
                SalesLine."Document No." := SalesHeader."No.";
                SalesLine."Line No." := StagingLine."Line No.";
                SalesLine.Insert(true);

                SalesLine.Validate(Type, StagingLine.Type);
                SalesLine.Validate("No.", StagingLine."No.");
                SalesLine.Validate(Description, StagingLine.Description);
                SalesLine.Validate("Description 2", StagingLine."Description 2");
                SalesLine.Validate("Unit of Measure Code", StagingLine."Unit of Measure Code");
                SalesLine.Validate(Quantity, StagingLine.Quantity);
                SalesLine.Validate("Qty. to Ship", StagingLine.Quantity);
                SalesLine.Validate("Qty. to Invoice", StagingLine.Quantity);
                SalesLine.Validate("Unit Price", StagingLine."Unit Price");
                SalesLine.Validate("Line Discount %", StagingLine."Line Discount %");
                SalesLine.Validate("VAT Prod. Posting Group", StagingLine."VAT Prod. Posting Group");
                SalesLine.Validate("Gen. Prod. Posting Group", StagingLine."Gen. Prod. Posting Group");

                SalesLine.Modify(true);
            until StagingLine.Next() = 0;
    end;

    local procedure PostSalesOrder(var SalesHeader: Record "Sales Header")
    var
        SalesPost: Codeunit "Sales-Post";
    begin
        SalesPost.Run(SalesHeader);
    end;
}
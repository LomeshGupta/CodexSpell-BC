page 81005 "Sales Tiles"
{
    // APIGroup = 'SalesTiles';
    // APIPublisher = 'Codexspell';
    // APIVersion = 'v1.0';
    Caption = 'salesTiles';
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "General Ledger Setup";
    // EntityName = 'SalesTile';
    // EntitySetName = 'SalesTiles';


    layout
    {
        area(Content)
        {
            group(overview)
            {
                field(totalsales; totalsales)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        salhea: Record "Sales Invoice Header";
    begin
        Clear(totalsales);

        salhea.Reset();
        salhea.CalcFields(Amount);
        if salhea.FindFirst() then
            repeat
                totalsales += salhea.Amount;
            until salhea.Next() = 0;
    end;

    trigger OnAfterGetRecord()
    var
        salhea: Record "Sales Invoice Header";
    begin
        Clear(totalsales);

        salhea.Reset();
        salhea.CalcFields(Amount);
        if salhea.FindFirst() then
            repeat
                totalsales += salhea.Amount;
            until salhea.Next() = 0;
    end;

    var
        totalsales: Decimal;
        dsa: Page 42;
}

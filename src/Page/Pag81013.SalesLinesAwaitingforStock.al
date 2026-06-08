page 81013 "Sales Lines Awaiting for Stock"
{
    ApplicationArea = All;
    Caption = 'Sales Lines Awaiting for Stock';
    PageType = List;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
        }
    }
    trigger OnOpenPage()
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange(Type, SalesLine.type::Item);
        SalesLine.SetFilter("Outstanding Quantity", '>%1', 0);

    end;
}

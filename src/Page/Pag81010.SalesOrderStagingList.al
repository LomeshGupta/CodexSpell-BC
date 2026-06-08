page 81010 "Sales Staging List"
{
    ApplicationArea = All;
    Caption = 'Sales Staging List';
    PageType = List;
    SourceTable = "Sales Staging Header";
    UsageCategory = Lists;
    CardPageId = "Sales Staging Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Document No. field.', Comment = '%';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = all;
                }
                field("External Order No."; Rec."External Order No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the External Order No. field.', Comment = '%';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Customer No. field.', Comment = '%';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Order Date field.', Comment = '%';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }
                field("Sell-to Name"; Rec."Sell-to Name")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Sell-to Name field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
            }
        }
    }
}

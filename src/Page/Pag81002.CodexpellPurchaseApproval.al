page 81002 "Codexpell Purchase Approval"
{
    // ApplicationArea = All;
    Caption = 'Codexpell Purchase Approval';
    PageType = ListPart;
    SourceTable = "Codexspell Purchase Approval";
    UsageCategory = Administration;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {


                field("User Id"; Rec."User Id")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the User Id field.', Comment = '%';
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sequence field.', Comment = '%';
                }
            }
        }
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    var
    begin
        rec.Sequence := xrec.Sequence + 1;
    end;

    var
        we: page "Web Services";
}

page 81003 "Login Sessions - CodexSpell"
{
    Caption = 'Login Sessions - CodexSpell';
    PageType = List;
    SourceTable = "Login Sessions CodexSpell";
    UsageCategory = None;
    DeleteAllowed = false;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("User Name"; Rec."User Name")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the User Name field.', Comment = '%';
                }
                field("Time"; Rec."Time")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Time field.', Comment = '%';
                }
                field(Location; Rec.Location)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Location field.', Comment = '%';
                }
                field(Device; Rec.Device)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Device field.', Comment = '%';
                }
                field("Type"; Rec."Type")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Type field.', Comment = '%';
                }
                field(Success; Rec.Success)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Success field.', Comment = '%';
                }
            }
        }
    }
}

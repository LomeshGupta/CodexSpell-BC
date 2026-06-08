table 81003 "Login Sessions CodexSpell"
{
    Caption = 'Login Sessions CodexSpell';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "User Name"; Code[20])
        {
            Caption = 'User Name';
        }
        field(3; "Time"; DateTime)
        {
            Caption = 'Time';
        }
        field(4; Location; Text[500])
        {
            Caption = 'Location';
        }
        field(5; Device; Text[500])
        {
            Caption = 'Device';
        }
        field(6; "Type"; Text[50])
        {
            Caption = 'Type';
        }
        field(7; Success; Boolean)
        {
            Caption = 'Success';
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
